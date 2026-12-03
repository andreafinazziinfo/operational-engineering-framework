#!/usr/bin/env bash
# Test automatici degli Hook Claude Code (.claude/hooks/) — pipe-test deterministici.
# Non sostituiscono il test live in sessione (ADOPTION_GUIDE.md passo 6), ma impediscono
# regressioni silenziose sui pattern. Gira in CI (check-consistency.yml).
#
# Uso: ./scripts/test_hooks.sh   Exit: 0 = tutti passati, 1 = almeno un fallimento

set -uo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
HOOKS="$ROOT/.claude/hooks"
PASS=0; FAILN=0

ok()   { PASS=$((PASS+1)); }
fail() { FAILN=$((FAILN+1)); echo "FAIL: $1"; }

command -v jq >/dev/null || { echo "jq richiesto"; exit 2; }

WORK=$(mktemp -d)
trap 'rm -rf -- "$WORK"' EXIT

# Repo di prova: uno pulito, uno sporco
git init -q "$WORK/clean" && git -C "$WORK/clean" -c user.name=t -c user.email=t@t commit -q --allow-empty -m init
git init -q "$WORK/dirty" && echo x > "$WORK/dirty/f" && git -C "$WORK/dirty" add f \
  && git -C "$WORK/dirty" -c user.name=t -c user.email=t@t commit -q -m init && echo y > "$WORK/dirty/f"

# expect <repo> <ask|allow> <comando>
expect() {
  local repo=$1 want=$2 cmd=$3 out got
  out=$(cd "$WORK/$repo" && jq -n --arg c "$cmd" '{tool_input:{command:$c}}' | bash "$HOOKS/check-destructive-git.sh")
  if printf '%s' "$out" | grep -q '"permissionDecision": "ask"'; then got=ask; else got=allow; fi
  if [ "$got" = "$want" ]; then ok; else fail "[$repo] '$cmd' → $got (atteso $want)"; fi
}

echo "=== check-destructive-git.sh ==="
# Classe A: scarta modifiche locali → ask solo se sporco
for c in 'git checkout -- f' 'git checkout .' 'git checkout -f main' 'git reset --hard' \
         'git reset --hard HEAD~1' 'git clean -fd' 'git clean --force' 'git restore f' \
         'git switch --discard-changes main' 'git switch -f main' 'ls && git reset --hard' \
         'echo a | git checkout -- f' '(git clean -fdx)'; do
  expect dirty ask "$c"; expect clean allow "$c"
done
# Classe B: sempre ask
for c in 'git push --force' 'git push -f origin main' 'git push origin +main' \
         'git stash drop' 'git stash clear' 'git branch -D feat' 'git branch --delete --force feat'; do
  expect dirty ask "$c"; expect clean ask "$c"
done
# Mai ask (falsi positivi da evitare)
for c in 'git status' 'git checkout main' 'git checkout -b feat' 'git push' 'git push origin main' \
         'git push --force-with-lease' 'git restore --staged f' 'git restore -S f' 'git stash' \
         'git stash pop' 'git branch -d feat' 'git reset HEAD~1' 'git clean -n' 'git log --format=-f' \
         'echo "git reset --hard"' 'git switch main' 'gitk --all' 'git commit -m "fix -f flag"'; do
  expect dirty allow "$c"
done

echo "=== check-next-session.sh ==="
mkdir -p "$WORK/ns"
run_ns() { (cd "$WORK/ns" && echo '{}' | CLAUDE_PROJECT_DIR="$WORK/ns" bash "$HOOKS/check-next-session.sh"); }
printf '**Ultima sessione**: %s\n' "$(date +%Y-%m-%d)" > "$WORK/ns/NEXT_SESSION.md"
[ -z "$(run_ns)" ] && ok || fail "NEXT_SESSION di oggi non deve dare avviso"
printf '**Ultima sessione**: 2020-01-01\n' > "$WORK/ns/NEXT_SESSION.md"
run_ns | grep -q 'non aggiornato da' && ok || fail "NEXT_SESSION del 2020 deve dare avviso"
# Da una sottocartella, con CLAUDE_PROJECT_DIR: deve trovare comunque il file
mkdir -p "$WORK/ns/sub"
(cd "$WORK/ns/sub" && echo '{}' | CLAUDE_PROJECT_DIR="$WORK/ns" bash "$HOOKS/check-next-session.sh") | grep -q 'non aggiornato da' \
  && ok || fail "SessionStart da sottocartella non trova NEXT_SESSION.md"
rm "$WORK/ns/NEXT_SESSION.md"
[ -z "$(run_ns)" ] && ok || fail "NEXT_SESSION assente deve essere no-op"

echo "=== check-framework-edit.sh ==="
out=$(jq -n '{tool_input:{file_path:"/tmp/README.md"}}' | bash "$HOOKS/check-framework-edit.sh")
[ -z "$out" ] && ok || fail "file non *_FRAMEWORK.md deve essere ignorato"
out=$(jq -n --arg f "$ROOT/0_META_FRAMEWORK.md" '{tool_input:{file_path:$f}}' | bash "$HOOKS/check-framework-edit.sh")
[ -z "$out" ] && ok || fail "repo pulito non deve dare avviso su 0_META_FRAMEWORK.md: $out"

echo ""
echo "Passati: $PASS · Falliti: $FAILN"
[ "$FAILN" -eq 0 ]
