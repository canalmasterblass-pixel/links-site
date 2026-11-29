# links-site

Páginas de links responsivas (WhatsApp, Telegram e outras redes) hospedadas no **GitHub Pages**.
O visitante abre o link e escolhe em qual rede quer entrar.

- Site principal: <https://canalmasterblass-pixel.github.io/links-site/>
- Outros sites: `https://canalmasterblass-pixel.github.io/links-site/sites/<slug>/`

## Estrutura do repositório

```
links-site/
├── index.html                  # site principal (publicado na raiz)
├── sites/<slug>/index.html     # sites adicionais, um por pasta
├── templates/links-page/       # modelo usado para criar novos sites
├── docs/                       # documentação completa (leia na ordem)
├── scripts/                    # automação: labels, milestones, issues, novo site
│   └── data/                   # listas editáveis de labels e milestones
└── .github/ISSUE_TEMPLATE/     # formulários de issue (bug, melhoria, novo site)
```

## Início rápido: criar um novo site

```bash
./scripts/new-site.sh minha-comunidade "Entre na minha comunidade"
nano sites/minha-comunidade/index.html     # troque os links (procure SEU_)
git add sites/minha-comunidade
git commit -m "Adiciona site minha-comunidade"
git push
```

## Documentação

| Arquivo | Conteúdo |
|---|---|
| [docs/01-ambiente-e-softwares.md](docs/01-ambiente-e-softwares.md) | Softwares, versões e instalação no Linux Mint |
| [docs/02-criar-o-site.md](docs/02-criar-o-site.md) | Como a página é feita (HTML/CSS) e como personalizar |
| [docs/03-git-e-github-pages.md](docs/03-git-e-github-pages.md) | Git, autenticação, push e GitHub Pages |
| [docs/04-erros-e-solucoes.md](docs/04-erros-e-solucoes.md) | Todos os erros encontrados e como foram resolvidos |
| [docs/05-novo-site.md](docs/05-novo-site.md) | Passo a passo para reproduzir outro site |
| [docs/06-issues-labels-milestones.md](docs/06-issues-labels-milestones.md) | Gestão do projeto via scripts (`gh`) |
| [docs/07-artefatos.md](docs/07-artefatos.md) | Índice de todos os artefatos do repositório |

## Gestão do projeto (labels, milestones, issues)

```bash
gh auth login                    # uma vez
./scripts/bootstrap-github.sh    # cria labels, milestones e issues
```
