# 001  Backup automático de configuração

Status: ✅ validado em laboratório virtual (EVE-NG/CHR, RouterOS 6.49.8) em 19/12/2026 — **restauração do backup ainda pendente de teste**.

**Tema:** [01 — Operação e backup](../docs/temas/01-operacao-e-backup/) · **Script:** [backup-automatico.rsc](backup-automatico.rsc) · **Checklist:** [checklist-validacao.md](checklist-validacao.md) · **Rollback:** [rollback.md](rollback.md) · **Evidências:** [evidencias/](evidencias/)

## Objetivo

Garantir um ponto de restauração recente da configuração, gerado automaticamente todos os dias, sem depender de alguém lembrar de fazer backup manual.

## Problema

Equipamento sem backup atualizado transforma qualquer falha em reconstrução manual de configuração, com o cliente parado esperando.

## Cenário

Um MikroTik em operação (ISP, empresa ou homelab) cuja configuração muda ao longo do tempo. Um agendamento diário às 03:00 executa o script, que gera os arquivos na memória do próprio equipamento; a cópia para fora do roteador continua sendo responsabilidade do operador.

![Diagrama do episódio 001](imagens/diagrama-backup.svg)

## Solução

Um script RouterOS que gera backup binário e exportação de texto com nome contendo identidade do equipamento e data, e registra o resultado no log. Agendado uma vez por dia, garante sempre um ponto de restauração recente.

## Pré-requisitos

- MikroTik com RouterOS 6.49 ou superior
- Acesso de escrita em System > Scripts e System > Scheduler
- Espaço livre para os arquivos de backup

## Instalação

1. Baixe `backup-automatico.rsc` desta pasta.
2. Envie o arquivo para o MikroTik (WinBox > Files) e importe:

```routeros
/import file-name=backup-automatico.rsc
```

Ou cole o conteúdo do arquivo em System > Scripts, criando o script `backup-automatico`.

3. Agende a execução diária às 03:00:

```routeros
/system scheduler add name=backup-diario interval=1d start-time=03:00:00 on-event="/system script run backup-automatico" comment="quarta-mikrotik-001"
```

## Comandos

O script completo está em [backup-automatico.rsc](backup-automatico.rsc). Para executar manualmente, sem esperar o agendamento:

```routeros
/system script run backup-automatico
```

## Verificação

```routeros
/file print where name~"backup"
/log print where message~"backup gerado"
```

Você deve ver dois arquivos novos com a data de hoje: `IDENTIDADE-mmm-dd-aaaa.backup` e `IDENTIDADE-mmm-dd-aaaa.rsc`, e a linha `backup gerado: ...` no log.

## Checklist de validação

Resultado real do teste em laboratório, incluindo o que não foi testado: [checklist-validacao.md](checklist-validacao.md).

## Troubleshooting

| Sintoma | Causa provável | Correção |
|---|---|---|
| Nenhum arquivo novo em `/file print` | Script não importado ou agendamento não criado | Confira `/system script print` e `/system scheduler print`; importe o `.rsc` e recrie o agendamento |
| Arquivo gerado sem a identidade esperada | `/system identity` não configurada | Defina a identidade do equipamento e rode o script de novo |
| Log sem a linha `backup gerado:` | Erro durante a execução (ex.: sem espaço livre) | Veja `/log print` completo e libere espaço removendo backups antigos |
| Backup existe, mas nunca foi restaurado | Restauração ainda não testada (pendência deste episódio) | Teste a restauração em laboratório antes de confiar no backup |

## Rollback

Resumo (detalhes em [rollback.md](rollback.md)):

```routeros
/system scheduler remove [find name=backup-diario]
/system script remove [find name=backup-automatico]
```

Os arquivos de backup já gerados não são apagados pelo rollback.

## Segurança

O arquivo `.backup` contém a configuração completa, incluindo senhas. Copie os arquivos para um local seguro fora do roteador e nunca publique um `.backup` real em repositório público.

## Validação em laboratório

Testado em 19/12/2026 em laboratório virtual EVE-NG com CHR (Cloud Hosted Router), RouterOS 6.49.8, identidade `PTT_SP-AS26162`. Execução do script gerou `PTT_SP-AS26162-dec-19-2026.backup` (17.1 KiB) e `PTT_SP-AS26162-dec-19-2026.rsc` (7.3 KiB), com registro de sucesso no log. **Não testado ainda:** restauração do backup e importação do export em equipamento limpo — pendência registrada no [checklist](checklist-validacao.md) e no [ROADMAP](../ROADMAP.md). Evidências: [evidencias/](evidencias/).
