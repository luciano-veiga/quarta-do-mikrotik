# Checklist de validação — 002 Monitoramento de link (Netwatch)

- **Ambiente:** EVE-NG com CHR (Cloud Hosted Router), sem rede externa
- **RouterOS:** 6.49.8
- **Data do teste:** 19/12/2026
- **Status:** ✅ Validado (caminho de queda confirmado em laboratório)

## Validação registrada

- [x] Regra Netwatch criada para `8.8.8.8` com `interval=30s` e comentário `quarta-mikrotik-002`.
- [x] Laboratório sem saída para a internet: o Netwatch detectou o alvo inacessível e o log registrou `QUARTA-MIKROTIK: link DOWN (8.8.8.8 inacessivel)`.
- [x] Rollback executado: regra removida com `/tool netwatch remove [find comment="quarta-mikrotik-002"]` e remoção confirmada.

## Não testado / observações

- [ ] Caminho de retorno (`link UP`) em laboratório com internet — usa o mesmo mecanismo do Netwatch; testável seguindo "Como verificar" no README.
- [ ] Alerta externo (e-mail/Telegram) — fora do escopo atual; o episódio registra em log.
- [ ] Múltiplos alvos monitorados — o script atual monitora um alvo.
- Lembrete: o Netwatch testa o alvo, não o link físico. Se o alvo (ex.: 8.8.8.8) cair, o log acusa queda mesmo com o link bom.
