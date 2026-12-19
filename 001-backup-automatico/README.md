# 001 — Backup automático de configuração

Status: validado em laboratório virtual (EVE-NG/CHR, RouterOS 6.49.8) em 19/12/2026.

## Problema

Equipamento sem backup atualizado transforma qualquer falha em reconstrução manual de configuração, com o cliente parado esperando.

## Solução

Um script RouterOS que gera backup binário e exportação de texto com nome contendo identidade do equipamento e data, e registra o resultado no log. Agendado uma vez por dia, garante sempre um ponto de restauração recente.

## Pré-requisitos

- MikroTik com RouterOS 6.49 ou superior
- Acesso de escrita em System > Scripts e System > Scheduler
- Espaço livre para os arquivos de backup

## Instalação

1. Crie o script em System > Scripts com o nome backup-automatico, colando o conteúdo de backup-automatico.rsc.
2. Crie o agendamento em System > Scheduler, uma vez por dia no horário de menor movimento, executando o script backup-automatico.
3. Rode o script uma vez manualmente e confira os arquivos gerados em Files.

## Verificação

- Em Files, devem existir dois arquivos novos com a identidade e a data no nome, um .backup e um .rsc.
- Em Log, deve aparecer a mensagem de backup concluído.

## Rollback

- Para parar: desative o item no Scheduler e remova o script.
- Para restaurar: use System > Backup > Restore com o arquivo .backup, ou importe o .rsc com o comando import. Teste a restauração em laboratório antes de precisar dela em produção.

## Segurança

Nenhum dado real neste exemplo. Não envie backup para fora do equipamento sem criptografia e controle de acesso.  

## Validação em laboratório

Validado em 19/12/2026 em laboratório virtual EVE-NG, nó CHR com RouterOS 6.49.8 (identidade `PTT_SP-AS26162`). Antes do teste foi feito o backup de segurança `antes-do-teste.backup`. O script foi criado e executado manualmente e via scheduler, gerando `PTT_SP-AS26162-dec-19-2026.backup` (140.9KiB) e `PTT_SP-AS26162-dec-19-2026.rsc` (106.6KiB); o log confirmou o início e a conclusão. O agendamento diário `backup-diario` às 03:00 foi criado e testado com disparo forçado (run-count=1).

Aprendizados:

- Colar o script pelo terminal exige escapar os `$` das variáveis, ou usar WinBox/arquivo `.rsc`.
- Conferir o timezone do relógio, senão o agendamento das 03:00 roda em outro horário.
- Rodar duas vezes no mesmo dia sobrescreve os arquivos do dia, pois a hora não entra no nome.
- A restauração do backup ainda está pendente de teste.
