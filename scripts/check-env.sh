#!/usr/bin/env bash
# Confere o ambiente de desenvolvimento.
ok()   { printf '  [ok]    %s\n' "$1"; }
falta(){ printf '  [FALTA] %s\n' "$1"; }

echo "Sistema:"
grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2- | tr -d '"' | sed 's/^/  /'
uname -m | sed 's/^/  arquitetura: /'

echo "Programas:"
for cmd in git gh nano unzip; do
  if command -v "$cmd" >/dev/null 2>&1; then ok "$cmd: $("$cmd" --version 2>&1 | head -n1)"
  else falta "$cmd (sudo apt install -y $cmd)"; fi
done

echo "Git:"
[[ -n "$(git config --global user.name)"  ]] && ok "user.name = $(git config --global user.name)"   || falta 'git config --global user.name "Seu Nome"'
[[ -n "$(git config --global user.email)" ]] && ok "user.email = $(git config --global user.email)" || falta 'git config --global user.email "seu@email.com"'
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  ok "remote: $(git remote get-url origin 2>/dev/null || echo 'nenhum')"
fi

echo "GitHub CLI:"
if command -v gh >/dev/null 2>&1; then
  gh auth status >/dev/null 2>&1 && ok "autenticado" || falta "gh auth login"
fi
