# 02 - Criar o site

## O que a página faz

- Mostra um cartão central com dois botões grandes: **WhatsApp** e **Telegram**.
- É responsiva: usa `clamp()`, `min()`, grid e `100dvh`, então se adapta a celular, tablet e desktop.
- Segue o tema claro ou escuro do aparelho (`prefers-color-scheme`).
- Respeita quem desativa animações (`prefers-reduced-motion`).
- Acessível: `aria-label`, foco visível, links com `rel="noopener noreferrer"`.

## Como personalizar

Tudo está em um único arquivo, `index.html`.

| O que mudar | Onde |
|---|---|
| Link do WhatsApp | `href="https://chat.whatsapp.com/SEU_CODIGO"` |
| Link do Telegram | `href="https://t.me/SEU_CANAL"` |
| Título e texto | `<title>`, `<h1>` e `<p class="sub">` |
| Cores | variáveis no bloco `:root { ... }` |
| Cores das marcas | `--wa` (WhatsApp) e `--tg` (Telegram) |

## Formatos de link

| Rede | Formato |
|---|---|
| WhatsApp (grupo) | `https://chat.whatsapp.com/CODIGO_DO_CONVITE` |
| WhatsApp (conversa direta) | `https://wa.me/5595999999999` (DDI + DDD + número, só dígitos) |
| Telegram (canal ou grupo) | `https://t.me/nome_do_canal` |

## Testar localmente

```bash
xdg-open index.html
```

Para testar o layout de celular: no Firefox, aperte `F12` e depois `Ctrl + Shift + M` (modo responsivo).

## Adicionar mais um botão

Copie um bloco `<a class="btn ..."> ... </a>`, crie uma classe de cor
(`a.insta { background: ... }`) e troque o ícone SVG e os textos.
