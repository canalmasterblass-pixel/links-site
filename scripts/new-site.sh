#!/usr/bin/env bash
# Uso: ./scripts/new-site.sh <slug> ["Título da página"]
set -euo pipefail
cd "$(dirname "$0")/.."

slug="${1:-}"
title="${2:-}"

if [[ -z "$slug" ]]; then
  echo 'Uso: ./scripts/new-site.sh <slug> ["Título da página"]'
  exit 1
fi
if ! [[ "$slug" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  echo "Slug inválido: use só letras minúsculas, números e hífens (ex.: minha-comunidade)."
  exit 1
fi

dest="sites/$slug"
if [[ -e "$dest" ]]; then
  echo "A pasta $dest já existe."
  exit 1
fi

mkdir -p sites
cp -r templates/links-page "$dest"

if [[ -n "$title" ]]; then
  esc="$(printf '%s' "$title" | sed 's/[&|\\]/\\&/g')"
  sed -i -e "s|Canais de Atendimento|$esc|g" -e "s|Canais de atendimento|$esc|g" "$dest/index.html"
fi

url="$(git remote get-url origin 2>/dev/null || true)"
owner="$(printf '%s' "$url" | sed -E 's#.*github\.com[:/]([^/]+)/([^/.]+)(\.git)?$#\1#')"
repo="$(printf '%s' "$url"  | sed -E 's#.*github\.com[:/]([^/]+)/([^/.]+)(\.git)?$#\2#')"

echo "Site criado em $dest"
echo
echo "Próximos passos:"
echo "  1. nano $dest/index.html    (troque SEU_CODIGO e SEU_CANAL)"
echo "  2. git add $dest && git commit -m \"Adiciona site $slug\" && git push"
if [[ -n "$owner" && "$owner" != "$url" ]]; then
  echo "  3. Endereço: https://$owner.github.io/$repo/sites/$slug/"
fi
