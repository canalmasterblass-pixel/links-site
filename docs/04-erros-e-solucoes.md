# 04 - Erros e soluções

Registro dos erros que realmente aconteceram durante o desenvolvimento (E01 a E04)
e de verificações preventivas (P01 a P03). Cada erro tem uma issue correspondente.

| ID | Resumo | Causa | Solução rápida |
|---|---|---|---|
| E01 | Push pediu login para o repositório errado | `remote` criado com o texto `SEU_USUARIO` | `git remote set-url origin <URL certa>` |
| E02 | `error: remote origin already exists` | `git remote add` repetido | usar `set-url` no lugar de `add` |
| E03 | `Password authentication is not supported` | senha da conta não vale para Git | `gh auth login` ou token com permissão `repo` |
| E04 | `! [rejected] main -> main (fetch first)` | GitHub tinha um commit inicial (README etc.) | `git pull --rebase origin main` e `git push` |

---

## E01 - Remote com placeholder

**Sintoma:** `git push` pediu usuário e senha, mas o endereço apontava para `SEU_USUARIO/links-site.git`.

**Causa:** o comando de exemplo foi copiado sem trocar `SEU_USUARIO` pelo usuário real.

**Solução:**
```bash
git remote set-url origin https://github.com/canalmasterblass-pixel/links-site.git
git remote -v
```

**Prevenção:** rode sempre `git remote -v` antes do primeiro `push`.

## E02 - `remote origin already exists`

**Sintoma:**
```
error: remote origin already exists.
```

**Causa:** o `origin` já tinha sido criado (com endereço errado) e `git remote add` não sobrescreve.

**Solução:** `git remote set-url origin <URL>`.
Para recomeçar do zero: `git remote remove origin` e depois `git remote add origin <URL>`.

## E03 - Autenticação por senha recusada

**Sintoma:**
```
remote: Invalid username or token. Password authentication is not supported for Git operations.
fatal: Authentication failed for 'https://github.com/.../links-site.git/'
```

**Causas possíveis:** usou a senha da conta; token sem a permissão `repo`; token expirado;
token colado com espaço; token de outra conta.

**Solução:** use o GitHub CLI (`gh auth login`) ou gere um token classic com `repo`
e cole no campo **Password**. Detalhes em [03-git-e-github-pages.md](03-git-e-github-pages.md).

**Nota:** ao digitar ou colar a senha/token no terminal, nada aparece. Isso é normal.

## E04 - Push rejeitado (`fetch first`)

**Sintoma:**
```
! [rejected]        main -> main (fetch first)
hint: Updates were rejected because the remote contains work that you do not have locally.
```

**Causa:** o repositório foi criado no GitHub com README, `.gitignore` ou licença,
gerando um commit que não existia na máquina local.

**Solução:**
```bash
git pull --rebase origin main
git push -u origin main
```

**Evitar:** criar o repositório no GitHub **sem** nenhum arquivo inicial.
**Último recurso** (apaga o que está no GitHub): `git push --force`. Só use com certeza.

## Mensagem que não é erro

`Everything up-to-date` significa que não há nada novo para enviar.

---

## Verificações preventivas

**P01 - Pages mostra 404:** confira Settings > Pages (branch `main`, `/ (root)`), aguarde 2 minutos
e confirme que o arquivo se chama `index.html` (minúsculo).

**P02 - Alteração não aparece no site:** confirme que fez `git push`, aguarde 1 a 2 minutos
e force a atualização do navegador com `Ctrl + F5`.

**P03 - Botão abre link errado:** procure `SEU_` no arquivo (`grep -n "SEU_" index.html`).
Se aparecer alguma linha, o placeholder não foi trocado.

---

## Como registrar um erro novo

1. Abra uma issue com o formulário **Bug** (`.github/ISSUE_TEMPLATE/bug.yml`), label `bug`.
2. Quando resolver, acrescente a seção neste arquivo com o próximo ID (E05, E06...)
   e feche a issue citando o commit.
