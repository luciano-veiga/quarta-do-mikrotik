# 001 — Backup automático de configuração

Status: em preparação, aguardando validação final no laboratório antes da estreia.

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
