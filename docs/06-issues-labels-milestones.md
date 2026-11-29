# 06 - Issues, labels e milestones via scripts

Tudo é criado com o GitHub CLI (`gh`), a partir de arquivos versionados.
Os scripts são **idempotentes**: pode rodar de novo sem duplicar nada.

## Pré-requisitos

```bash
gh auth login
gh auth status
cd ~/links-site          # os scripts usam o repositório da pasta atual
```

## Scripts

| Script | Faz | Lê |
|---|---|---|
| `scripts/setup-labels.sh` | Cria ou atualiza labels | `scripts/data/labels.txt` |
| `scripts/setup-milestones.sh` | Cria milestones que não existem | `scripts/data/milestones.txt` |
| `scripts/create-issues.sh` | Cria as issues (e fecha as já concluídas) | o próprio script |
| `scripts/bootstrap-github.sh` | Roda os três em ordem | - |

```bash
./scripts/bootstrap-github.sh
```

## Formato dos dados

`labels.txt`: `nome|cor-hex-sem-#|descrição`
`milestones.txt`: `título|descrição`

Para uma label ou milestone nova, acrescente uma linha e rode o script correspondente.

## Labels

| Grupo | Labels |
|---|---|
| Tipo | `bug`, `enhancement`, `documentation`, `setup`, `new-site` |
| Área | `area:git`, `area:html-css`, `area:pages`, `area:scripts`, `area:ambiente` |
| Prioridade | `prioridade:alta`, `prioridade:media`, `prioridade:baixa` |
| Estado | `resolvido` |

## Milestones

| Milestone | Objetivo |
|---|---|
| M1 - Ambiente e Git | Preparar Linux Mint, Git e autenticação |
| M2 - Site base | Página com WhatsApp e Telegram |
| M3 - Publicação | Repositório no GitHub e GitHub Pages |
| M4 - Reuso e documentação | Documentação e script para novos sites |
| M5 - Melhorias | Domínio próprio, prévia de compartilhamento etc. |

## Criar issues à mão

```bash
gh issue create --title "Título" --body "Texto" \
  --label "enhancement,area:html-css" --milestone "M5 - Melhorias"
gh issue close 12 --reason completed --comment "Feito no commit abc1234"
gh issue list --state all
```

Também há formulários no site do GitHub (Issues > New issue): **Bug**, **Melhoria** e **Novo site**.

## Problemas comuns

| Mensagem | Solução |
|---|---|
| `gh: command not found` | `sudo apt install -y gh` |
| `HTTP 401` ou `not logged in` | `gh auth login` |
| `HTTP 404` ao criar milestone | rode dentro da pasta do repositório; confirme `git remote -v` |
| `could not add label` | rode `./scripts/setup-labels.sh` antes de criar issues |
