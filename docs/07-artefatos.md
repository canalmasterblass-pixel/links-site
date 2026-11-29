# 07 - Índice de artefatos

| Caminho | Tipo | Função |
|---|---|---|
| `index.html` | Site | Página principal publicada na raiz |
| `sites/<slug>/index.html` | Site | Sites adicionais |
| `templates/links-page/index.html` | Modelo | Base para novos sites |
| `README.md` | Documentação | Visão geral e início rápido |
| `docs/01-ambiente-e-softwares.md` | Documentação | Softwares e instalação |
| `docs/02-criar-o-site.md` | Documentação | Estrutura e personalização da página |
| `docs/03-git-e-github-pages.md` | Documentação | Git, login, push e Pages |
| `docs/04-erros-e-solucoes.md` | Documentação | Erros E01 a E04 e prevenção |
| `docs/05-novo-site.md` | Documentação | Como criar outro site |
| `docs/06-issues-labels-milestones.md` | Documentação | Gestão com `gh` |
| `docs/08-comparacao-versoes.md` | Documentação | Comparação entre as versões da página e changelog |
| `docs/09-branches.md` | Documentação | Fluxo para testar mudanças em branch |
| `scripts/check-env.sh` | Script | Confere softwares e login |
| `scripts/new-site.sh` | Script | Cria um site a partir do modelo |
| `scripts/setup-labels.sh` | Script | Cria labels |
| `scripts/setup-milestones.sh` | Script | Cria milestones |
| `scripts/create-issues.sh` | Script | Cria issues iniciais |
| `scripts/bootstrap-github.sh` | Script | Executa labels, milestones e issues |
| `scripts/data/labels.txt` | Dados | Lista de labels |
| `scripts/data/milestones.txt` | Dados | Lista de milestones |
| `.github/ISSUE_TEMPLATE/*.yml` | Modelo | Formulários de issue |
| `.gitignore` | Configuração | Evita versionar segredos e lixo |

## Regra de manutenção

Ao criar ou mudar um artefato, atualize esta tabela no mesmo commit.
