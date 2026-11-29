# 01 - Ambiente e softwares

## Ambiente usado

| Item | Valor |
|---|---|
| Sistema operacional | Linux Mint 22.3 x86_64 |
| Execução | Máquina virtual VirtualBox (terminal `usuario@maquina-VirtualBox`) |
| Pasta do projeto | `~/links-site` |
| Hospedagem | GitHub Pages (branch `main`, pasta `/ (root)`) |

## Softwares

| Software | Para que serve | Instalar | Ver a versão |
|---|---|---|---|
| Git | Versionar o código e enviar ao GitHub | `sudo apt install -y git` | `git --version` |
| GitHub CLI (`gh`) | Login sem token manual, criar labels, milestones e issues | `sudo apt install -y gh` | `gh --version` |
| nano | Editar arquivos no terminal | já vem no Linux Mint | `nano --version` |
| Navegador (Firefox) | Testar o site e configurar o GitHub | já vem no Linux Mint | - |
| unzip | Extrair o pacote de documentação | `sudo apt install -y unzip` | `unzip -v` |
| Conta GitHub | Repositório e Pages | github.com | - |

O site em si usa apenas HTML5 e CSS3, sem frameworks, sem build e sem dependências.
Por isso qualquer navegador abre o `index.html` direto do disco.

## Configuração inicial do Git (uma vez)

```bash
git config --global user.name "Seu Nome"
git config --global user.email "seu@email.com"
git config --global init.defaultBranch main
```

## Verificação automática

```bash
./scripts/check-env.sh
```

Se `gh` não estiver instalado e o `apt` não achar o pacote, siga as instruções oficiais em
<https://github.com/cli/cli/blob/trunk/docs/install_linux.md>.
