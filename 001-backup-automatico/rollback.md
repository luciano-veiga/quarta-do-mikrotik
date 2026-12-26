# Rollback — 001 Backup automático

Este episódio cria apenas dois objetos: o script `backup-automatico` e o agendamento `backup-diario` (03:00). O rollback remove os dois, nesta ordem:

```routeros
/system scheduler remove [find name=backup-diario]
/system script remove [find name=backup-automatico]
```

## Verificação do rollback

```routeros
/system scheduler print where name=backup-diario
/system script print where name=backup-automatico
```

Resultado esperado: nenhuma linha retornada nos dois comandos.

## Arquivos gerados

Os arquivos `IDENTIDADE-mmm-dd-aaaa.backup` e `IDENTIDADE-mmm-dd-aaaa.rsc` já gerados **não** são removidos pelo rollback — eles são o seu backup. Se quiser apagá-los manualmente:

```routeros
/file print
/file remove <nome-do-arquivo>
```

> Atenção: o `.backup` contém a configuração completa, incluindo senhas. Guarde fora do roteador, em local seguro, e nunca publique esse arquivo.
