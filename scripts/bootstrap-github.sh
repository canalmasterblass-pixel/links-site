#!/usr/bin/env bash
# Prepara o GitHub do projeto: labels, milestones e issues (ordem importa).
set -euo pipefail
cd "$(dirname "$0")/.."

command -v gh >/dev/null || { echo "Instale o GitHub CLI: sudo apt install -y gh"; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Faça login primeiro: gh auth login"; exit 1; }

echo "== Labels ==";     ./scripts/setup-labels.sh
echo "== Milestones =="; ./scripts/setup-milestones.sh
echo "== Issues ==";     ./scripts/create-issues.sh
echo "Concluído."
