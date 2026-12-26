# Checklist de validação — 001 Backup automático

- **Ambiente:** EVE-NG com CHR (Cloud Hosted Router)
- **RouterOS:** 6.49.8
- **Data do teste:** 19/12/2026
- **Status:** ✅ Validado, com pendência (restauração ainda não testada)

## Validação registrada

- [x] Script [`backup-automatico.rsc`](backup-automatico.rsc) executado em laboratório.
- [x] Arquivo de backup binário gerado no padrão `IDENTIDADE-mmm-dd-aaaa.backup` (ex.: `CHR-backup-dec-19-2026.backup`).
- [x] Export da configuração gerado no padrão `IDENTIDADE-mmm-dd-aaaa.rsc`.
- [x] Registro `backup gerado: ...` conferido no log.
- [x] Agendamento diário às 03:00 (`backup-diario`) criado conforme o README.

## Não testado / pendências

- [ ] **Restauração do backup** (`.backup`) em laboratório — pendente.
- [ ] Importação do export `.rsc` em um roteador limpo — pendente.
- [ ] Cópia automática dos arquivos para fora do roteador (FTP/SFTP/e-mail) — fora do escopo atual do script.

Enquanto a restauração não for testada, este episódio permanece como "validado, com pendência" no [ROADMAP](../ROADMAP.md). Backup que nunca foi restaurado é só uma esperança.
