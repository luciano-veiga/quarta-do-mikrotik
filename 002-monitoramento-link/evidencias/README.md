# Evidências — 002 Monitoramento de link (Netwatch)

## Validação registrada

- **Ambiente:** EVE-NG com CHR (Cloud Hosted Router), sem rede externa
- **RouterOS:** 6.49.8
- **Data:** 19/12/2026
- **Cenário:** alvo monitorado 8.8.8.8, `interval=30s`, comentário `quarta-mikrotik-002`.
- **Caminho de queda:** como o laboratório não tinha saída para a internet, o Netwatch detectou o alvo inacessível e o log registrou `QUARTA-MIKROTIK: link DOWN (8.8.8.8 inacessivel)`.
- **Rollback:** regra removida e remoção confirmada.
- **Caminho de retorno (`link UP`):** não exercitado neste laboratório (sem internet); usa o mesmo mecanismo do Netwatch e é testável em rede com internet seguindo "Como verificar" no [README](../README.md).

## Regras desta pasta

- Só evidência sanitizada: sem senhas, sem chaves, sem IPs ou nomes de clientes reais.
- Saídas de comando e prints futuros da validação entram aqui, com data e versão do RouterOS.
