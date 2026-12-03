#!/usr/bin/env bash
# Stampa le note di release: la prima sezione "## [" di CHANGELOG.md,
# fino alla sezione "## [" successiva (esclusa). Usato da .github/workflows/release.yml.
# Uso: scripts/release_notes.sh [file-changelog]   (default: CHANGELOG.md nella root del repo)
# Exit code: 0 = note stampate, 1 = nessuna sezione trovata.

set -euo pipefail
CHANGELOG="${1:-$(dirname "$0")/../CHANGELOG.md}"

NOTES=$(awk '
  /^## \[/ { if (found) exit; found = 1 }
  found && $0 != "---" { print }   # il separatore tra sezioni non fa parte delle note
' "$CHANGELOG")

if [ -z "$NOTES" ]; then
  echo "Nessuna sezione '## [' in $CHANGELOG" >&2
  exit 1
fi
printf '%s\n' "$NOTES" | sed -e :a -e '/^\n*$/{$d;N;ba' -e '}'
