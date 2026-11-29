# 09 - Testar mudanças em uma branch

Use uma branch para testar sem mexer na `main`, que é a publicada no GitHub Pages.

## Fluxo

```bash
cd ~/links-site
git status                       # deve estar limpo
git switch main && git pull
git switch -c teste-novo-layout  # cria e entra na branch
# ... altere os arquivos ...
git diff --stat
xdg-open index.html              # testar localmente
git add index.html
git commit -m "Teste: descreva a mudança"
git push -u origin teste-novo-layout
```

## Ver online

| Caminho | Como | Cuidado |
|---|---|---|
| Só local | `xdg-open index.html` ou `python3 -m http.server 8000` | Nenhum |
| Pull Request | `gh pr create --fill` | Só mostra diferenças, não publica |
| Pages na branch | Settings > Pages > Branch | O site público passa a mostrar o teste; volte para `main` depois |

## Aprovar ou descartar

```bash
# Aprovar
git switch main
git merge teste-novo-layout
git push
git branch -d teste-novo-layout
git push origin --delete teste-novo-layout

# Descartar (sem volta fácil)
git switch main
git branch -D teste-novo-layout
git push origin --delete teste-novo-layout
```

## Erros comuns

| Mensagem | Solução |
|---|---|
| `fatal: A branch named '...' already exists` | Outro nome, ou `git switch <nome>` |
| `Your local changes ... would be overwritten` | `git add` + `git commit`, ou `git stash` |
| `The current branch ... has no upstream branch` | `git push -u origin <nome>` |

## Padrão de nomes

`teste-<assunto>` para experimentos, `site-<slug>` para novos sites, `docs-<assunto>` para documentação.
