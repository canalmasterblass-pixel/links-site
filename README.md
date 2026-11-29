# links-site

Páginas de links responsivas (WhatsApp, Telegram e outras redes) hospedadas no **GitHub Pages**.
O visitante abre o link e escolhe em qual rede quer conversar.

- Site principal: <https://canalmasterblass-pixel.github.io/links-site/>
- Outros sites: `https://canalmasterblass-pixel.github.io/links-site/sites/<slug>/`

**Versão atual da página:** v1.1 (atendimento). Veja o que mudou em [docs/08-comparacao-versoes.md](docs/08-comparacao-versoes.md).

## O que a página tem

- Dois botões: **WhatsApp** (conversa direta via `wa.me`, com mensagem pronta) e **Telegram** (bot ou canal)
- Layout responsivo para celular, tablet e desktop, com tema claro e escuro automático
- HTML e CSS puros em um único arquivo, sem build e sem dependências
- Prévia de compartilhamento (Open Graph básico), logo em SVG e acessibilidade (`aria-label`, foco visível, `prefers-reduced-motion`)

## Estrutura do repositório

```
links-site/
├── index.html                  # site principal (publicado na raiz)
├── sites/<slug>/index.html     # sites adicionais, um por pasta
├── templates/links-page/       # modelo (v1.1) usado para criar novos sites
├── docs/                       # documentação completa (leia na ordem)
├── scripts/                    # automação: labels, milestones, issues, novo site
│   └── data/                   # listas editáveis de labels e milestones
└── .github/ISSUE_TEMPLATE/     # formulários de issue (bug, melhoria, novo site)
```

## Início rápido

**Criar um novo site**
```bash
./scripts/new-site.sh minha-empresa "Atendimento Minha Empresa"
nano sites/minha-empresa/index.html     # troque SEU_NUMERO e SEU_CANAL_OU_BOT
grep -n "SEU_" sites/minha-empresa/index.html   # não deve sobrar nada
git add sites/minha-empresa
git commit -m "Adiciona site minha-empresa"
git push
```

**Testar uma mudança sem mexer no site publicado**
```bash
git switch -c teste-meu-ajuste
# edite, teste, depois:
git add . && git commit -m "Teste: meu ajuste" && git push -u origin teste-meu-ajuste
```

**Preparar a gestão no GitHub (uma vez)**
```bash
gh auth login
./scripts/bootstrap-github.sh    # labels, milestones e issues
```

## Formatos de link

| Rede | Formato |
|---|---|
| WhatsApp (conversa) | `https://wa.me/5595999999999?text=Ol%C3%A1` (DDI + DDD + número, só dígitos) |
| WhatsApp (grupo) | `https://chat.whatsapp.com/CODIGO_DO_CONVITE` |
| Telegram | `https://t.me/nome_de_usuario` (canal, grupo ou bot) |

## Documentação

| Arquivo | Conteúdo |
|---|---|
| [docs/01-ambiente-e-softwares.md](docs/01-ambiente-e-softwares.md) | Softwares, versões e instalação no Linux Mint |
| [docs/02-criar-o-site.md](docs/02-criar-o-site.md) | Como a página é feita (HTML/CSS) e como personalizar |
| [docs/03-git-e-github-pages.md](docs/03-git-e-github-pages.md) | Git, autenticação, push e GitHub Pages |
| [docs/04-erros-e-solucoes.md](docs/04-erros-e-solucoes.md) | Erros encontrados e como foram resolvidos |
| [docs/05-novo-site.md](docs/05-novo-site.md) | Passo a passo para reproduzir outro site |
| [docs/06-issues-labels-milestones.md](docs/06-issues-labels-milestones.md) | Gestão do projeto via scripts (`gh`) |
| [docs/07-artefatos.md](docs/07-artefatos.md) | Índice de todos os artefatos do repositório |
| [docs/08-comparacao-versoes.md](docs/08-comparacao-versoes.md) | Comparação v1.0 e v1.1 e changelog |
| [docs/09-branches.md](docs/09-branches.md) | Fluxo para testar mudanças em branch |

## Changelog resumido

| Versão | Mudanças |
|---|---|
| v1.1 | Textos de atendimento, WhatsApp direto, Telegram via bot, logo SVG, Open Graph básico, `theme-color` claro/escuro, ajustes de blur e animação |
| v1.0 | Primeira versão: WhatsApp (grupo) e Telegram (canal) |

## Segurança

- Nunca versione tokens, senhas ou arquivos `.env` (o `.gitignore` já bloqueia os mais comuns).
- Números de telefone e links colocados no HTML ficam públicos, inclusive no histórico do Git. Use apenas contatos que podem ser públicos.
