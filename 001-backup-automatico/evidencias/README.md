# Evidências — 001 Backup automático

## Validação registrada

- **Ambiente:** EVE-NG com CHR (Cloud Hosted Router), identidade `PTT_SP-AS26162`
- **RouterOS:** 6.49.8
- **Data:** 19/12/2026
- **Resultado:** script executado com sucesso; arquivos `PTT_SP-AS26162-dec-19-2026.backup` (17.1 KiB) e `PTT_SP-AS26162-dec-19-2026.rsc` (7.3 KiB) gerados e conferidos com `/file print`; registro de sucesso no log.

## Pendência

A **restauração** do backup ainda não foi testada. Quando for, a evidência (comandos e saída sanitizada) entra nesta pasta e o [checklist de validação](../checklist-validacao.md) é atualizado.

## Regras desta pasta

- Só evidência sanitizada: sem senhas, sem chaves, sem IPs ou nomes de clientes.
- Nunca commitar arquivo `.backup` real — ele contém a configuração completa, incluindo senhas.
