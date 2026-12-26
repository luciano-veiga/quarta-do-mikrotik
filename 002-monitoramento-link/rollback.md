# Rollback — 002 Monitoramento de link (Netwatch)

Este episódio cria apenas uma regra do Netwatch, identificada pelo comentário `quarta-mikrotik-002`. Para desfazer:

```routeros
/tool netwatch remove [find comment="quarta-mikrotik-002"]
```

## Verificação do rollback

```routeros
/tool netwatch print where comment="quarta-mikrotik-002"
```

Resultado esperado: nenhuma linha retornada.

Os registros já gravados no log (`QUARTA-MIKROTIK: link DOWN/UP ...`) não são apagados pelo rollback — eles são o histórico do monitoramento.
