#!/usr/bin/env bash
# Hook PreToolUse su Bash — chiude l'incidente #4 (SELF_IMPROVEMENT_LOG.md): un comando git
# distruttivo eseguito senza verificare prima git status. Non blocca in modo assoluto: forza
# solo la richiesta di conferma (permissionDecision "ask").
# Vedi ADR-005.md, HOOKS_ENFORCEMENT_PLAN.md unità 1.
#
# Due classi di rischio (audit 2026-12-03):
#   A. scarta modifiche locali → chiede conferma solo se il working tree è sporco
#      (checkout -- / checkout . / checkout -f, reset --hard, clean -f, restore senza --staged,
#       switch --discard-changes / -f)
#   B. perde storia o lavoro indipendentemente dal working tree → chiede sempre conferma
#      (push --force / -f senza --force-with-lease, stash drop / clear, branch -D)

set -uo pipefail

INPUT=$(cat)
COMMAND=$(printf '%s' "$INPUT" | jq -r '.tool_input.command // empty' 2>/dev/null)

[ -z "$COMMAND" ] && exit 0

# Inizio di un comando: inizio riga o dopo ; && || | ( — poi spazi, poi "git"
P='(^|;|&&|\|\|?|\()[[:space:]]*git[[:space:]]+'

# Fine di un'opzione: spazio, fine riga o separatore di comando
T='([[:space:]]|$|[);&|])'

has() { printf '%s' "$COMMAND" | grep -qE "${P}$1"; }

CLASS=""
# --- Classe B: sempre ---
if has "push.*[[:space:]](--force|-[a-zA-Z]*f[a-zA-Z]*)$T" \
   && ! has 'push.*--force-with-lease'; then
  CLASS="B"
elif has 'push[[:space:]]+(.*[[:space:]])?\+[^[:space:]]+'; then
  CLASS="B"   # refspec forzato: git push origin +main
elif has 'stash[[:space:]]+(drop|clear)'; then
  CLASS="B"
elif has 'branch[[:space:]]+(.*[[:space:]])?(-D|--delete[[:space:]]+--force|--force[[:space:]]+--delete)'"$T"; then
  CLASS="B"
# --- Classe A: solo con working tree sporco ---
elif has 'checkout[[:space:]]+(.*[[:space:]])?(--|\.|-f|--force)'"$T"; then
  CLASS="A"
elif has 'reset[[:space:]]+(.*[[:space:]])?--hard'"$T"; then
  CLASS="A"
elif has 'clean[[:space:]]+(.*[[:space:]])?(-[a-zA-Z]*f[a-zA-Z]*|--force)'"$T"; then
  CLASS="A"
elif has 'restore[[:space:]]' && ! has 'restore[[:space:]]+(.*[[:space:]])?(--staged|-S)'"$T"; then
  CLASS="A"
elif has 'switch[[:space:]]+(.*[[:space:]])?(--discard-changes|-f|--force)'"$T"; then
  CLASS="A"
fi

[ -z "$CLASS" ] && exit 0

if [ "$CLASS" = "A" ]; then
  git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0
  DIRTY=$(git status --porcelain 2>/dev/null)
  [ -z "$DIRTY" ] && exit 0
  REASON="Comando git che scarta modifiche locali ('$COMMAND') con modifiche non committate nel working tree. Incidente #4 in SELF_IMPROVEMENT_LOG.md: uno stash o un commit prima di procedere evita di perdere lavoro. Confermi comunque?"
else
  REASON="Comando git che può perdere storia o lavoro non recuperabile ('$COMMAND'): push forzato, stash eliminato o branch cancellato senza merge. Preferisci --force-with-lease per i push. Confermi comunque?"
fi

jq -n --arg reason "$REASON" '{
  hookSpecificOutput: {
    hookEventName: "PreToolUse",
    permissionDecision: "ask",
    permissionDecisionReason: $reason
  }
}'
exit 0
