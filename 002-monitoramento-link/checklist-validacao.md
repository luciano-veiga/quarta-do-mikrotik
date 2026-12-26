# Checklist de validação — 002 Monitoramento de link (Netwatch)

- **Ambiente:** EVE-NG com CHR (Cloud Hosted Router)
- **RouterOS:** 6.49.8
- **Data do teste:** 19/12/2026
- **Status:** ✅ Validado

## Validação registrada

- [x] Netwatch configurado para `8.8.8.8` com `interval=10s` e `timeout=2s`.
- [x] Estado inicial `up` confirmado com `/tool netwatch print`.
- [x] Queda simulada (interface do link desativada): log registrou `LINK CAIU`.
- [x] Retorno simulado (interface reativada): log registrou `LINK VOLTOU`.
- [x] Scripts de transição conferidos: `/system script print where name~"link"`.

## Não testado / observações

- [ ] Alerta externo (e-mail/Telegram) — fora do escopo atual; o episódio registra em log.
- [ ] Múltiplos alvos monitorados — o script atual monitora um alvo; duplique o bloco para outros links.
- Lembrete: o Netwatch testa o alvo, não o link físico. Se o alvo (ex.: 8.8.8.8) cair, o log acusa queda mesmo com o link bom.
