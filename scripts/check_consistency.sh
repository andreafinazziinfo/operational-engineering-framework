#!/usr/bin/env bash
# Verifica meccanica del manuale — link relativi e ancore rotti, versioni "Compatibile con" disallineate,
# copertura skill, staleness del log (opzionale), riferimenti a progetti specifici (denylist).
#
# Perché esiste: il self-audit 2026-07-24 aveva dichiarato "✅ Eseguito" un fix di link mai
# applicato, scoperto 6 settimane dopo per caso (vedi HEALTH.md Parte 2, addendum,
# HEALTH.md Parte 1 dimensione 4). Un self-audit auto-dichiarato non è verifica: questo script lo è.
#
# Uso: ./scripts/check_consistency.sh   (dalla root del repo, o da qualsiasi punto)
# Exit code: 0 = tutto pulito, 1 = trovati problemi (lista su stdout)

set -uo pipefail
cd "$(dirname "$0")/.." || exit 2
FAIL=0
SKIPPED=""   # check saltati: la riga RISULTATO li dichiara, "pulito" da solo non basta

echo "=== 1. Link relativi e ancore rotti ==="
# Un solo processo python3 in batch invece di uno per link (~615 link nel repo):
# la versione precedente spawnava un subprocess per link, ~19s totali su questa
# macchina — abbastanza da far scadere il timeout dell'hook PostToolUse
# check-framework-edit.sh (HOOKS_ENFORCEMENT_PLAN.md unità 2, scoperto testando
# l'hook dal vivo, non ipotetico). Stesso comportamento, ordini di grandezza più veloce.
BROKEN_LINKS=0
PAIRS_FILE=$(mktemp)
while IFS= read -r -d '' f; do
  d=$(dirname "$f")
  while IFS= read -r link; do
    [ -z "$link" ] && continue
    printf '%s\t%s\t%s\n' "$f" "$d" "$link" >> "$PAIRS_FILE"
  done < <(grep -oE '\]\(\.[^)]+\)' "$f" 2>/dev/null | sed -E 's/^\]\((.*)\)$/\1/' | sed 's/#.*//' | sort -u)
done < <(find . -name "*.md" -not -path "./.git/*" -print0)

# Il blocco python fa anche il controllo delle ancore (#sezione, TD-003) sui target .md, con gli slug
# come li genera GitHub. Il codice è tra apici singoli per la shell: non usarne nel sorgente python.
while IFS=$'\t' read -r broken_f broken_link; do
  echo "BROKEN: $broken_f -> $broken_link"
  BROKEN_LINKS=$((BROKEN_LINKS + 1))
done < <(PYTHONIOENCODING=utf-8 python3 -c '
import html, io, os, re, sys, unicodedata
from urllib.parse import unquote
for line in io.TextIOWrapper(sys.stdin.buffer, encoding="utf-8"):
    f, d, link = line.rstrip("\n").split("\t")
    if not os.path.exists(os.path.normpath(os.path.join(d, link))):
        print(f + "\t" + link)

def prose(path):  # testo senza blocchi di codice e commenti HTML
    out, fence = [], None
    for line in io.open(path, encoding="utf-8-sig", errors="replace"):
        m = re.match(r"[ \t>]*(`{3,}(?=[^`]*$)|~{3,})(.*)", line)
        if fence:
            if m and m[1].startswith(fence) and not m[2].strip():
                fence = None
        elif m:
            fence = m[1]
        else:
            out.append(line)
    return re.sub(r"<!--.*?-->", "", "".join(out), flags=re.S)

def slug(title):
    title = re.sub(r"!\[[^\]]*\]\([^)]*\)", "", title)
    parts = re.split(r"(`+)(.*?)\1", re.sub(r"\[((?:[^\[\]]|\[[^\]]*\])*)\]\([^)]*\)", r"\1", title))
    for i in range(0, len(parts), 3):  # fuori dal codice: via tag HTML ed enfasi con _
        parts[i] = html.unescape(re.sub(r"(?<!\w)(_+)(?=\S)(.*?\S)\1(?!\w)", r"\2", re.sub(r"</?[A-Za-z][^>]*>", "", parts[i])))
    text = "".join(p for i, p in enumerate(parts) if i % 3 != 1).strip().lower()
    return "".join(c for c in text if c in "- " or unicodedata.category(c)[0] in "LM" or unicodedata.category(c) in ("Nd", "Nl", "Pc")).replace(" ", "-")

cache = {}
def anchors(path):
    if path not in cache:
        text, found, count = prose(path), set(), {}
        for title in re.findall(r"^(?: {0,3}>)* {0,3}#{1,6}[ \t]+(.*?)(?:[ \t]+#+)?[ \t]*$", text, re.M):
            base = new = slug(title)
            while new in found:
                count[base] = count.get(base, 0) + 1
                new = base + "-" + str(count[base])
            found.add(new)
        cache[path] = found.union(re.findall(r"<a\s[^>]*?\b(?:id|name)=[\x22\x27]([^\x22\x27]+)", text))
    return cache[path]

for root, dirs, files in os.walk("."):
    dirs[:] = [x for x in dirs if x != ".git"]
    for f in (os.path.join(root, n) for n in files if n.endswith(".md")):
        body = re.sub(r"(`+).*?\1", "", prose(f))
        for link in sorted(set(re.findall(r"\]\(\s*<?([^)\s>]*#[^)\s>]*)", body))):
            path, anchor = link.split("#", 1)
            target = os.path.normpath(os.path.join(root, unquote(path))) if path else f
            if "://" in path or not anchor or not target.endswith(".md") or not os.path.isfile(target):
                continue
            if unquote(anchor) not in anchors(target):
                print(f + "\t" + link)
' < "$PAIRS_FILE")
rm -f "$PAIRS_FILE"

if [ "$BROKEN_LINKS" -eq 0 ]; then
  echo "OK — 0 link rotti"
else
  echo "TROVATI $BROKEN_LINKS link rotti"
  FAIL=1
fi

echo ""
echo "=== 2. Coerenza versioni (\"Compatibile con\") ==="

# File numerati con header Versione/Compatibile con
FRAMEWORK_FILES="0_META_FRAMEWORK.md 1_DESIGN_FRAMEWORK.md 2_EXECUTION_FRAMEWORK.md 3_OPERATIONS_FRAMEWORK.md 4_AI_AGENT_FRAMEWORK.md 5_BROWNFIELD_FRAMEWORK.md 6_STRATEGY_FRAMEWORK.md 7_COLLABORATION_FRAMEWORK.md"

declare -A REAL_VERSION
for f in $FRAMEWORK_FILES; do
  [ -f "$f" ] || continue
  alias=$(echo "$f" | sed 's/_FRAMEWORK\.md$//')
  v=$(grep -m1 '^\*\*Versione\*\*' "$f" | grep -oE '[0-9]+\.[0-9]+')
  REAL_VERSION["$alias"]="$v"
done

MISMATCH=0
for f in $FRAMEWORK_FILES; do
  [ -f "$f" ] || continue
  compat_line=$(grep -m1 '^\*\*Compatibile con\*\*' "$f")
  for alias in "${!REAL_VERSION[@]}"; do
    real="${REAL_VERSION[$alias]}"
    # cerca riferimenti tipo `ALIAS` vX.Y nella riga Compatibile con di $f
    claimed=$(echo "$compat_line" | grep -oE "\`${alias}\` v[0-9]+\.[0-9]+" | grep -oE '[0-9]+\.[0-9]+' | head -1)
    if [ -n "$claimed" ] && [ "$claimed" != "$real" ]; then
      echo "STALE: $f dichiara $alias v$claimed, ma $alias è a v$real"
      MISMATCH=$((MISMATCH + 1))
    fi
  done
done

if [ "$MISMATCH" -eq 0 ]; then
  echo "OK — versioni coerenti su tutti gli 8 file"
else
  echo "TROVATE $MISMATCH dichiarazioni di versione disallineate"
  FAIL=1
fi

echo ""
echo "=== 3. Copertura skill canonica (.claude/skills/operational-engineering-framework/SKILL.md) ==="

SKILL_FILE=".claude/skills/operational-engineering-framework/SKILL.md"
# Artefatti trasversali che la skill deve conoscere per pianificare/eseguire un task.
# Non ogni file .md del repo (CHANGELOG, LICENSE, ADR storiche non servono qui) — solo
# quelli che uno svolgimento reale di un task dovrebbe usare o aggiornare.
EXPECTED_ARTIFACTS="SPEC_TEMPLATE.md POST_MORTEM_TEMPLATE.md HEALTH.md SELF_IMPROVEMENT_LOG.md NEXT_SESSION.md TECHNICAL_DEBT_LEDGER.md DEFINITION_OF_DONE.md DISCOVERY_CHECKLIST.md FAQ.md ADOPTION_GUIDE.md QUICK_LIGHT.md THREAT_MODEL_TEMPLATE.md DR_BACKUP_PLAN.md RESPONSIBLE_AI_POLICY.md"

MISSING_FROM_SKILL=0
if [ -f "$SKILL_FILE" ]; then
  for artifact in $EXPECTED_ARTIFACTS; do
    if ! grep -q "$artifact" "$SKILL_FILE"; then
      echo "MISSING dalla skill: $artifact non referenziato in $SKILL_FILE"
      MISSING_FROM_SKILL=$((MISSING_FROM_SKILL + 1))
    fi
  done
  if [ "$MISSING_FROM_SKILL" -eq 0 ]; then
    echo "OK — skill referenzia tutti gli artefatti trasversali attesi"
  else
    echo "TROVATI $MISSING_FROM_SKILL artefatti non referenziati nella skill"
    FAIL=1
  fi
else
  echo "SKIP — $SKILL_FILE non trovato"
fi

echo ""
echo "=== 4. Staleness SELF_IMPROVEMENT_LOG.md (solo se INCLUDE_STALENESS_CHECK=1) ==="

# Circuit breaker per il loop di auto-miglioramento (ADR-005, gap #9 in SELF_IMPROVEMENT_LOG.md):
# check_consistency.sh verifica coerenza strutturale, non se il loop di logging è ancora vivo.
# Disattivato di default per non cambiare il comportamento del job push/pull_request esistente —
# attivato solo dal job CI schedulato settimanale (o manualmente per test).
if [ "${INCLUDE_STALENESS_CHECK:-0}" = "1" ]; then
  LOG_FILE="SELF_IMPROVEMENT_LOG.md"
  STALENESS_THRESHOLD_DAYS=30
  if [ -f "$LOG_FILE" ]; then
    LAST_DATE=$(grep -oE '^### [0-9]{4}-[0-9]{2}-[0-9]{2}' "$LOG_FILE" | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' | sort -u | tail -1)
    if [ -z "$LAST_DATE" ]; then
      echo "TROVATO: nessuna data di voce riconosciuta in $LOG_FILE"
      FAIL=1
    else
      LAST_EPOCH=$(date -d "$LAST_DATE" +%s 2>/dev/null \
        || date -j -f %Y-%m-%d "$LAST_DATE" +%s 2>/dev/null \
        || python3 -c "import sys,datetime;print(int(datetime.datetime.strptime(sys.argv[1],'%Y-%m-%d').timestamp()))" "$LAST_DATE")
      NOW_EPOCH=$(date +%s)
      DAYS_SINCE=$(( (NOW_EPOCH - LAST_EPOCH) / 86400 ))
      if [ "$DAYS_SINCE" -gt "$STALENESS_THRESHOLD_DAYS" ]; then
        echo "STALE: ultima voce in $LOG_FILE è del $LAST_DATE, $DAYS_SINCE giorni fa (soglia: $STALENESS_THRESHOLD_DAYS)"
        FAIL=1
      else
        echo "OK — ultima voce $LAST_DATE, $DAYS_SINCE giorni fa (soglia: $STALENESS_THRESHOLD_DAYS)"
      fi
    fi
  else
    echo "SKIP — $LOG_FILE non trovato"
  fi
else
  echo "SKIP — check disattivato di default (attivo solo nel job CI schedulato settimanale)"
fi

echo ""
echo "=== 5. Riferimenti a progetti specifici (Pilastro 8, TD-001) ==="

# Chiude TD-001: il Pilastro 8 ("zero riferimenti a progetti specifici") è stato violato due volte
# (2026-09-04, 9 file; 2026-11-14, ADR-014/015) e rilevato solo a mano. La denylist NON sta nel repo
# (elencare i nomi da nascondere li pubblicherebbe): arriva da LEAK_DENYLIST (secret CI, un termine
# per riga) oppure da .leak-denylist locale (gitignored). Match case-insensitive su stringhe fisse.
# Se la denylist manca: in locale e nelle pull_request il check è SKIP (dichiarato nella riga
# RISULTATO); in CI su push a main (GITHUB_ACTIONS=true, GITHUB_REF=refs/heads/main, evento diverso
# da pull_request) è FAIL, perché un check di sicurezza che passa in silenzio non protegge.
DENYLIST_FILE=""
if [ -n "${LEAK_DENYLIST:-}" ]; then
  DENYLIST_FILE=$(mktemp)
  printf '%s\n' "$LEAK_DENYLIST" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//' | grep -v '^$' > "$DENYLIST_FILE"
elif [ -f ".leak-denylist" ]; then
  DENYLIST_FILE=$(mktemp)
  sed 's/^[[:space:]]*//;s/[[:space:]]*$//' .leak-denylist | grep -v '^#' | grep -v '^$' > "$DENYLIST_FILE"
fi

if [ -z "$DENYLIST_FILE" ]; then
  if [ "${GITHUB_ACTIONS:-}" = "true" ] && [ "${GITHUB_REF:-}" = "refs/heads/main" ] \
     && [ "${GITHUB_EVENT_NAME:-}" != "pull_request" ]; then
    echo "FAIL — secret LEAK_DENYLIST mancante: Check 5 non attivo (vedi LOCAL_ACTIONS.md A2)"
    FAIL=1
  else
    echo "SKIP — nessuna denylist (imposta il secret LEAK_DENYLIST o crea .leak-denylist)"
    SKIPPED="$SKIPPED Check 5 SKIP: nessuna denylist;"
  fi
elif [ ! -s "$DENYLIST_FILE" ]; then
  echo "SKIP — denylist vuota"
  SKIPPED="$SKIPPED Check 5 SKIP: denylist vuota;"
  rm -f "$DENYLIST_FILE"
else
  LEAKS=$(grep -rniIF -f "$DENYLIST_FILE" --exclude-dir=.git --exclude=.leak-denylist . 2>/dev/null)
  rm -f "$DENYLIST_FILE"
  if [ -z "$LEAKS" ]; then
    echo "OK — nessun termine della denylist trovato"
  else
    # Stampa solo file:riga, non il contenuto: in CI il log è pubblico e ripeterebbe il termine.
    echo "$LEAKS" | cut -d: -f1,2 | sed 's/^/LEAK: /'
    echo "TROVATI $(echo "$LEAKS" | wc -l | tr -d ' ') riferimenti a termini della denylist"
    FAIL=1
  fi
fi

echo ""
echo "=== 6. Scadenza self-audit (solo se INCLUDE_STALENESS_CHECK=1) ==="

# Il self-audit trimestrale 2026-10-24 è stato saltato per 42 giorni senza che nessun check lo
# notasse (HEALTH.md Parte 2, Self-audit 2026-Q4). Legge la data in 0_META_FRAMEWORK.md e fallisce
# se è scaduta da più di 14 giorni. Stesso gating del Check 4: gira nel job settimanale (-> ci-alarm).
if [ "${INCLUDE_STALENESS_CHECK:-0}" = "1" ]; then
  META_FILE="0_META_FRAMEWORK.md"
  AUDIT_GRACE_DAYS=14
  DUE_DATE=$(grep -m1 -E '^\*\*Prossimo self-audit consigliato\*\*: [0-9]{4}-[0-9]{2}-[0-9]{2}' "$META_FILE" 2>/dev/null | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' | head -1)
  if [ -z "$DUE_DATE" ]; then
    echo "TROVATO: nessuna riga \"Prossimo self-audit consigliato: YYYY-MM-DD\" in $META_FILE"
    FAIL=1
  else
    DUE_EPOCH=$(date -d "$DUE_DATE" +%s 2>/dev/null \
      || date -j -f %Y-%m-%d "$DUE_DATE" +%s 2>/dev/null \
      || python3 -c "import sys,datetime;print(int(datetime.datetime.strptime(sys.argv[1],'%Y-%m-%d').timestamp()))" "$DUE_DATE")
    OVERDUE=$(( ($(date +%s) - DUE_EPOCH) / 86400 ))
    if [ "$OVERDUE" -gt "$AUDIT_GRACE_DAYS" ]; then
      echo "STALE: self-audit previsto per il $DUE_DATE, scaduto da $OVERDUE giorni (tolleranza: $AUDIT_GRACE_DAYS)"
      FAIL=1
    else
      echo "OK — prossimo self-audit $DUE_DATE (scarto: $OVERDUE giorni, tolleranza: $AUDIT_GRACE_DAYS)"
    fi
  fi
else
  echo "SKIP — check disattivato di default (attivo solo nel job CI schedulato settimanale)"
fi

echo ""
if [ "$FAIL" -eq 0 ]; then
  if [ -n "$SKIPPED" ]; then
    echo "=== RISULTATO: pulito (${SKIPPED# }) ===" | sed 's/;)/)/'
  else
    echo "=== RISULTATO: pulito ==="
  fi
else
  echo "=== RISULTATO: problemi trovati — vedi sopra ==="
fi
exit $FAIL
