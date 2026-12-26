# 02 — Monitoramento e disponibilidade

Tema dos episódios de monitoramento: detecção de queda de link, alertas e registro de eventos.

## Objetivo

Saber que o link caiu (e que voltou) sem depender de reclamação de cliente, usando recursos nativos do RouterOS como o Netwatch.

## Episódios

| Episódio | Status |
|---|---|
| [002 — Monitoramento de link (Netwatch)](../../../002-monitoramento-link/) | ✅ Validado em EVE-NG/CHR (RouterOS 6.49.8, 19/12/2026): queda e retorno do link registrados no log. |

## Checklist do tema

- [ ] Alvo monitorado responde ao ping em operação normal.
- [ ] Queda simulada gera registro/alerta.
- [ ] Retorno do link gera registro/alerta.
- [ ] Rollback documentado em cada episódio.
