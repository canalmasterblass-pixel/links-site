#!/usr/bin/env bash
# Cria as issues iniciais (histórico do projeto + próximos passos).
# Issues com estado "closed" já foram concluídas e são fechadas após criadas.
set -euo pipefail
cd "$(dirname "$0")/.."

existentes="$(gh issue list --state all --limit 500 --json title --jq '.[].title')"

# issue "título" "labels" "milestone" "open|closed"   (corpo vem do stdin)
issue() {
  local title="$1" labels="$2" milestone="$3" state="$4" body url num
  body="$(cat)"
  if grep -Fxq "$title" <<<"$existentes"; then
    echo "já existe: $title"
    return 0
  fi
  url="$(gh issue create --title "$title" --body "$body" --label "$labels" --milestone "$milestone")"
  num="${url##*/}"
  echo "criada #$num: $title"
  if [[ "$state" == "closed" ]]; then
    gh issue close "$num" --reason completed \
      --comment "Concluído. Detalhes na documentação do repositório (pasta docs/)." >/dev/null
  fi
}

# ---------------- M1 ----------------
issue "Preparar ambiente no Linux Mint 22.3" "setup,area:ambiente,documentation" "M1 - Ambiente e Git" closed <<'X'
Instalar e configurar Git, GitHub CLI e nano no Linux Mint 22.3 (x86_64, VirtualBox).

Documentação: `docs/01-ambiente-e-softwares.md`. Verificação: `scripts/check-env.sh`.
X

issue "Configurar autenticação no GitHub (token ou gh)" "setup,area:git" "M1 - Ambiente e Git" closed <<'X'
O GitHub não aceita senha da conta para operações Git. Usar `gh auth login` ou token classic com permissão `repo`.

Documentação: `docs/03-git-e-github-pages.md`.
X

# ---------------- M2 ----------------
issue "Criar página de links com WhatsApp e Telegram" "enhancement,area:html-css" "M2 - Site base" closed <<'X'
Página única, bonita, moderna e responsiva, em HTML e CSS puros, com dois botões grandes.
Segue tema claro/escuro e respeita `prefers-reduced-motion`.

Documentação: `docs/02-criar-o-site.md`.
X

# ---------------- M3 ----------------
issue "Versionar o projeto e publicar no GitHub" "setup,area:git" "M3 - Publicação" closed <<'X'
Inicializar repositório local, criar `links-site` no GitHub, ligar o `origin` e enviar a branch `main`.
X

issue "Erro E01: remote criado com SEU_USUARIO" "bug,resolvido,area:git" "M3 - Publicação" closed <<'X'
**Sintoma:** push pediu login para um repositório errado.
**Causa:** placeholder `SEU_USUARIO` copiado sem troca.
**Solução:** `git remote set-url origin <URL>` e conferir com `git remote -v`.

Detalhes: `docs/04-erros-e-solucoes.md` (E01).
X

issue "Erro E02: remote origin already exists" "bug,resolvido,area:git" "M3 - Publicação" closed <<'X'
**Causa:** `git remote add` repetido.
**Solução:** usar `git remote set-url`.

Detalhes: `docs/04-erros-e-solucoes.md` (E02).
X

issue "Erro E03: Password authentication is not supported" "bug,resolvido,area:git" "M3 - Publicação" closed <<'X'
**Sintoma:** `Invalid username or token. Password authentication is not supported for Git operations.`
**Solução:** autenticar com `gh auth login` ou token classic com permissão `repo`.

Detalhes: `docs/04-erros-e-solucoes.md` (E03).
X

issue "Erro E04: push rejeitado (fetch first)" "bug,resolvido,area:git" "M3 - Publicação" closed <<'X'
**Causa:** o repositório do GitHub já tinha um commit inicial.
**Solução:** `git pull --rebase origin main` e depois `git push -u origin main`.

Detalhes: `docs/04-erros-e-solucoes.md` (E04).
X

issue "Ativar GitHub Pages (main, /root)" "setup,area:pages,prioridade:alta" "M3 - Publicação" open <<'X'
Settings > Pages > Deploy from a branch > `main` > `/ (root)`.

Critério de pronto: `https://canalmasterblass-pixel.github.io/links-site/` abre a página.
X

issue "Trocar links de exemplo pelos links reais" "enhancement,area:html-css,prioridade:alta" "M3 - Publicação" open <<'X'
Substituir `SEU_CODIGO` e `SEU_CANAL` no `index.html`.

Critério de pronto: `grep -n "SEU_" index.html` sem resultados e botões testados no celular.
X

# ---------------- M4 ----------------
issue "Documentar o projeto no repositório" "documentation" "M4 - Reuso e documentação" open <<'X'
README, pasta `docs/` (ambiente, site, Git, erros, novo site, issues, artefatos).
X

issue "Script para criar novos sites a partir do modelo" "enhancement,area:scripts" "M4 - Reuso e documentação" open <<'X'
`scripts/new-site.sh <slug> "Título"` copia `templates/links-page/` para `sites/<slug>/`.

Critério de pronto: site novo abre em `/sites/<slug>/` no GitHub Pages.
X

issue "Automatizar labels, milestones e issues com gh" "enhancement,area:scripts" "M4 - Reuso e documentação" open <<'X'
Scripts idempotentes em `scripts/` lendo `scripts/data/*.txt`.
X

# ---------------- M5 ----------------
issue "Domínio próprio para o site" "enhancement,area:pages,prioridade:baixa" "M5 - Melhorias" open <<'X'
Configurar domínio personalizado no GitHub Pages (arquivo `CNAME` e DNS).
X

issue "Prévia de compartilhamento (Open Graph) com imagem" "enhancement,area:html-css,prioridade:media" "M5 - Melhorias" open <<'X'
Adicionar meta tags `og:title`, `og:description` e `og:image` ao modelo.
X

issue "Terceiro botão opcional (Instagram, YouTube etc.)" "enhancement,area:html-css,prioridade:baixa" "M5 - Melhorias" open <<'X'
Ver `docs/02-criar-o-site.md` (seção Adicionar mais um botão).
X
