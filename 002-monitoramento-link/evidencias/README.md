# Evidências — 002 Monitoramento de link (Netwatch)

## Validação registrada

- **Ambiente:** EVE-NG com CHR (Cloud Hosted Router)
- **RouterOS:** 6.49.8
- **Data:** 19/12/2026
- **Cenário:** CHR com rota padrão para 192.168.0.1; alvo monitorado 8.8.8.8, `interval=30s`, comentário `quarta-mikrotik-002`.
- **Queda simulada:** rota padrão desabilitada → log registrou `QUARTA-MIKROTIK: link DOWN (8.8.8.8 inacessivel)`.
- **Retorno simulado:** rota reabilitada → log registrou `QUARTA-MIKROTIK: link UP (8.8.8.8 acessivel)`.

## Regras desta pasta

- Só evidência sanitizada: sem senhas, sem chaves, sem IPs ou nomes de clientes reais.
- Saídas de comando e prints futuros da validação entram aqui, com data e versão do RouterOS.
