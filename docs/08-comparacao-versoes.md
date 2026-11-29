# 08 - Comparação entre versões da página

Compara a **v1.0** (primeira versão, criada no início do projeto) com a **v1.1** (versão de atendimento, atual).
Os "ganhos" marcados como *esperado* vêm da mudança técnica e não foram medidos em aparelhos reais.

## Resumo

A v1.1 mantém o mesmo layout e a mesma estrutura de código. As melhorias estão em renderização, compartilhamento,
acessibilidade e no uso real dos botões (conversa direta com atendimento).

## Tabela comparativa

| Item | v1.0 | v1.1 | O que melhorou |
|---|---|---|---|
| Logo | Emoji 💬 no texto | SVG inline | Aparece igual em qualquer sistema; não depende da fonte de emoji |
| `theme-color` | Um valor (escuro) | Dois valores, claro e escuro | Barra do navegador no celular acompanha o tema |
| Compartilhamento | Sem meta tags Open Graph | `og:type`, `og:title`, `og:description` | Prévia com título e descrição ao compartilhar o link |
| Rodapé (ano) | Vazio até o JavaScript rodar | `2026` já no HTML; JS atualiza | Mostra o ano mesmo sem JavaScript |
| Desfoque do cartão | `blur(18px)` | `blur(12px)` | Menos custo gráfico em aparelhos fracos *(esperado)* |
| Animação de entrada | 0,6 s, desloca 16 px | 0,45 s, desloca 12 px | Entrada mais rápida e discreta |
| Efeito ao passar o mouse | sobe 3 px, brilho 1,08 | sobe 2 px, brilho 1,06 | Mais sutil |
| Modo claro | Cartão com 75% de opacidade | 82% de opacidade | Mais contraste do texto sobre o fundo |
| Pré-resolução de DNS | Não tinha | `dns-prefetch` para `wa.me` e `t.me` | Clique ligeiramente mais rápido *(esperado, ganho pequeno)* |
| `aria-label` do menu | "Links da comunidade" | "Canais de atendimento" | Descreve o conteúdo real para leitores de tela |
| Título e textos | "Entre na nossa comunidade", "Entrar no grupo/canal" | "Canais de atendimento", "Falar com atendente" | Adequado ao uso como atendimento |
| Botão WhatsApp | Convite de grupo (`chat.whatsapp.com/...`) | Conversa direta (`wa.me/NUMERO?text=...`) | Abre o chat com mensagem já escrita |
| Botão Telegram | Canal (`t.me/canal`) | Bot de atendimento (`t.me/bot`) | Atendimento automatizado |

## O que não mudou

Grid e responsividade (`clamp`, `min`, `100dvh`), cores e gradientes das marcas, tema claro/escuro,
`prefers-reduced-motion`, foco visível, `rel="noopener noreferrer"` e uso de HTML e CSS puros em um único arquivo.

## Ainda pode melhorar

| Item | Por quê |
|---|---|
| `og:image` e `og:url` | Sem imagem, a prévia de compartilhamento fica só com texto |
| Favicon | Sem ele, o navegador pede `/favicon.ico` e recebe erro 404 |
| `twitter:card` | Prévia melhor em redes que não usam Open Graph |
| Número de telefone no HTML | O número fica público no código e no histórico do Git; ok se for número comercial |

## Changelog

| Versão | Data | Mudanças |
|---|---|---|
| v1.0 | 2026-11-29 | Página com WhatsApp (grupo) e Telegram (canal), logo em emoji, sem Open Graph |
| v1.1 | 2026-11-29 | Textos de atendimento, WhatsApp direto, Telegram via bot, logo SVG, Open Graph básico, `theme-color` duplo, `dns-prefetch`, ajustes de blur e animação |
| v1.1-modelo | 2026-11-29 | `templates/links-page/` passa a usar a v1.1 com os placeholders `SEU_NUMERO` e `SEU_CANAL_OU_BOT`; `new-site.sh` troca o título nas duas grafias |

## Como comparar você mesmo

```bash
git log --oneline -- index.html          # histórico do arquivo
git diff <commit-antigo> <commit-novo> -- index.html
git diff --stat main teste-novo-layout   # entre branches
```
