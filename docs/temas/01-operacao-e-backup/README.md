# 01 — Operação e backup

Tema dos episódios de operação do dia a dia: backup, export de configuração, agendamento e recuperação.

## Objetivo

Garantir que a configuração do roteador possa ser recuperada depois de uma falha, de uma troca de equipamento ou de um erro humano — com backup gerado automaticamente e restauração testada.

## Episódios

| Episódio | Status |
|---|---|
| [001 — Backup automático](../../../001-backup-automatico/) | ✅ Validado em EVE-NG/CHR (RouterOS 6.49.8, 19/12/2026). **Restauração do backup pendente de teste.** |

## Checklist do tema

- [ ] Backup binário e export `.rsc` gerados automaticamente.
- [ ] Arquivos copiados para fora do roteador.
- [ ] Restauração testada em laboratório (pendente no episódio 001).
- [ ] Rollback documentado em cada episódio.
