# 05 - Reproduzir outro site neste repositório

## Passo a passo

1. Atualize o repositório: `git pull`
2. Crie o site a partir do modelo:
   ```bash
   ./scripts/new-site.sh minha-comunidade "Entre na minha comunidade"
   ```
   O `slug` usa só letras minúsculas, números e hífens.
   O título informado substitui o texto "Canais de atendimento" no `<title>`, no `og:title`, no `<h1>` e no `aria-label`.
3. Troque os links reais:
   ```bash
   nano sites/minha-comunidade/index.html
   grep -n "SEU_" sites/minha-comunidade/index.html    # não deve sobrar nada
   ```
4. Teste: `xdg-open sites/minha-comunidade/index.html`
5. Publique:
   ```bash
   git add sites/minha-comunidade
   git commit -m "Adiciona site minha-comunidade"
   git push
   ```
6. Acesse em 1 a 2 minutos:
   `https://canalmasterblass-pixel.github.io/links-site/sites/minha-comunidade/`

## Checklist

- [ ] Slug sem espaços ou acentos
- [ ] Links do WhatsApp e Telegram trocados
- [ ] `grep -n "SEU_"` sem resultado
- [ ] Testado em largura de celular (F12 + Ctrl + Shift + M)
- [ ] Commit e push feitos
- [ ] Endereço público abre e os botões funcionam
- [ ] Issue de "Novo site" aberta e fechada (formulário **Novo site**)

## Alterar o modelo para todos os próximos sites

Edite `templates/links-page/index.html`. Sites já criados **não** mudam sozinhos,
pois cada um é uma cópia.
