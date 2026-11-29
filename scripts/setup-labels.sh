#!/usr/bin/env bash
# Cria ou atualiza as labels listadas em scripts/data/labels.txt
set -euo pipefail
cd "$(dirname "$0")/.."

while IFS='|' read -r name color desc; do
  [[ -z "${name:-}" || "$name" == \#* ]] && continue
  gh label create "$name" --color "$color" --description "$desc" --force >/dev/null
  echo "label ok: $name"
done < scripts/data/labels.txt
