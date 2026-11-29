#!/usr/bin/env bash
# Cria os milestones de scripts/data/milestones.txt que ainda não existem
set -euo pipefail
cd "$(dirname "$0")/.."

existentes="$(gh api "repos/{owner}/{repo}/milestones?state=all&per_page=100" --jq '.[].title')"

while IFS='|' read -r title desc; do
  [[ -z "${title:-}" || "$title" == \#* ]] && continue
  if grep -Fxq "$title" <<<"$existentes"; then
    echo "milestone já existe: $title"
  else
    gh api -X POST "repos/{owner}/{repo}/milestones" \
      -f title="$title" -f description="$desc" -f state=open >/dev/null
    echo "milestone criado: $title"
  fi
done < scripts/data/milestones.txt
