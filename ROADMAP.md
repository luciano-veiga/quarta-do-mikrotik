# Roadmap — Quarta do MikroTik

Este roadmap é público e honesto: só entra como **validado** o episódio que foi testado em laboratório, com evidência registrada na pasta do episódio. Rascunho não é episódio publicado.

## Status dos episódios

| Episódio | Tema | Status | Validação registrada |
|---|---|---|---|
| [001 — Backup automático](001-backup-automatico/) | Operação e backup | ✅ Validado, com pendência | EVE-NG/CHR, RouterOS 6.49.8, 19/12/2026. **Restauração do backup ainda pendente de teste.** |
| [002 — Monitoramento de link (Netwatch)](002-monitoramento-link/) | Monitoramento e disponibilidade | ✅ Validado | EVE-NG/CHR, RouterOS 6.49.8, 19/12/2026. Caminho de queda (`link DOWN`) confirmado em laboratório sem rede externa; caminho de retorno (`link UP`) pelo mesmo mecanismo, a exercitar em rede com internet. |
| 003 | A definir | 📝 Rascunho — não validado | Sem pasta pública até passar pelo checklist de validação. |
| CGNAT | Roteamento e CGNAT | 📝 Rascunho — não validado | Sem pasta pública até passar pelo checklist de validação. |

## Pendências conhecidas

- [ ] Testar a **restauração** do backup do episódio 001 em laboratório e registrar a evidência em `001-backup-automatico/evidencias/`.
- [ ] Exercitar o caminho de retorno (`link UP`) do episódio 002 em rede com internet e registrar a evidência.
- [ ] Validar o episódio 003 em laboratório antes de publicar a pasta.
- [ ] Validar o tema CGNAT em laboratório antes de publicar a pasta.

## Como um episódio sai do rascunho

1. Nasce a partir de [`docs/modelos/modelo-episodio/`](docs/modelos/modelo-episodio/).
2. É testado em laboratório (ver [`docs/laboratorio.md`](docs/laboratorio.md)).
3. O `checklist-validacao.md` do episódio é preenchido com o resultado real, incluindo o que **não** foi testado.
4. Só então a pasta do episódio é publicada e este roadmap é atualizado.

## Organização por tema

Os episódios ficam na raiz, em ordem cronológica (`001-...`, `002-...`), para os links já divulgados nunca quebrarem. A navegação por assunto fica em [`docs/temas/`](docs/temas/).
