# 03 - Git, autenticação e GitHub Pages

## 1. Repositório local

```bash
mkdir -p ~/links-site && cd ~/links-site
git init -b main
git add index.html
git commit -m "Primeira versão do site de links"
```

## 2. Repositório no GitHub

Crie em **New repository** com o nome `links-site`.
Se marcar README, `.gitignore` ou licença, o GitHub cria um commit que você não tem local
(veja o erro E04 em [04-erros-e-solucoes.md](04-erros-e-solucoes.md)).

## 3. Ligar os dois

```bash
git remote add origin https://github.com/canalmasterblass-pixel/links-site.git
git remote -v        # CONFIRA o endereço antes de enviar
```

Para corrigir um endereço errado: `git remote set-url origin <URL>`.

## 4. Autenticação

O GitHub **não aceita a senha da conta** para Git. Escolha uma opção:

**Opção A: GitHub CLI (recomendada)**
```bash
gh auth login      # GitHub.com > HTTPS > Yes > Login with a web browser
```

**Opção B: Personal Access Token**
Settings > Developer settings > Personal access tokens > Tokens (classic) > permissão `repo`.
No `git push`, use o token no lugar da senha. Nada aparece na tela ao colar, é normal.
Para o Git lembrar: `git config --global credential.helper store` (guarda em texto puro).

> Nunca coloque o token em arquivo do repositório, issue ou print.

## 5. Primeiro envio

```bash
git push -u origin main
# Se der "fetch first":
git pull --rebase origin main
git push -u origin main
```

## 6. GitHub Pages

Repositório > **Settings > Pages > Build and deployment**:

| Campo | Valor |
|---|---|
| Source | Deploy from a branch |
| Branch | `main` |
| Pasta | `/ (root)` |

O endereço aparece em 1 a 2 minutos: `https://<usuario>.github.io/links-site/`.

## 7. Rotina de atualização

```bash
git status
git add .
git commit -m "Descreva a mudança"
git push
```
