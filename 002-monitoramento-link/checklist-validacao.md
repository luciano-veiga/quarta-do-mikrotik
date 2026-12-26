# Checklist de validação — 002 Monitoramento de link (Netwatch)

- **Ambiente:** EVE-NG com CHR (Cloud Hosted Router)
- **RouterOS:** 6.49.8
- **Data do teste:** 19/12/2026
- **Status:** ✅ Validado

## Validação registrada

- [x] Regra Netwatch criada para `8.8.8.8` com `interval=30s` e comentário `quarta-mikrotik-002`.
- [x] Queda simulada (rota padrão desabilitada): após o intervalo, o log registrou `QUARTA-MIKROTIK: link DOWN (8.8.8.8 inacessivel)`.
- [x] Retorno simulado (rota reabilitada): o log registrou `QUARTA-MIKROTIK: link UP (8.8.8.8 acessivel)`.
- [x] Regra conferida com `/tool netwatch print` e eventos com `/log print where message~"QUARTA-MIKROTIK"`.

## Não testado / observações

- [ ] Alerta externo (e-mail/Telegram) — fora do escopo atual; o episódio registra em log.
- [ ] Múltiplos alvos monitorados — o script atual monitora um alvo.
- Lembrete: o Netwatch testa o alvo, não o link físico. Se o alvo (ex.: 8.8.8.8) cair, o log acusa queda mesmo com o link bom.
