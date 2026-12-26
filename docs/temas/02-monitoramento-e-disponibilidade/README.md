# 02 — Monitoramento e disponibilidade

Tema dos episódios de monitoramento: detecção de queda de link, alertas e registro de eventos.

## Objetivo

Saber que o link caiu (e que voltou) sem depender de reclamação de cliente, usando recursos nativos do RouterOS como o Netwatch.

## Episódios

| Episódio | Status |
|---|---|
| [002 — Monitoramento de link (Netwatch)](../../../002-monitoramento-link/) | ✅ Validado em EVE-NG/CHR (RouterOS 6.49.8, 19/12/2026): caminho de queda (`link DOWN`) confirmado em laboratório sem rede externa; retorno (`link UP`) pelo mesmo mecanismo. |

## Checklist do tema

- [x] Queda detectada e registrada no log (episódio 002, em laboratório).
- [ ] Retorno do link exercitado em rede com internet e registrado.
- [ ] Alvo monitorado responde ao ping em operação normal.
- [ ] Rollback documentado em cada episódio.
