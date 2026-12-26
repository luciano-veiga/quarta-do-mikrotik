# Episódio 002 — Monitoramento de link com Netwatch

Status: ✅ validado em laboratório virtual (EVE-NG/CHR, RouterOS 6.49.8) em 19/12/2026.

**Tema:** [02 — Monitoramento e disponibilidade](../docs/temas/02-monitoramento-e-disponibilidade/) · **Script:** [monitoramento-link.rsc](monitoramento-link.rsc) · **Checklist:** [checklist-validacao.md](checklist-validacao.md) · **Rollback:** [rollback.md](rollback.md) · **Evidências:** [evidencias/](evidencias/)

## Objetivo

Detectar queda e retorno de um link automaticamente e deixar o evento registrado no log do roteador, sem depender de reclamação de cliente.

## O problema

No NOC, descobrir que um link caiu só quando o cliente liga é tarde demais.
O MikroTik tem uma ferramenta simples para vigiar um host: o **Netwatch**.
Ele faz ping periódico em um IP e executa um script quando o host
responde (up) ou para de responder (down).

## Cenário

Um MikroTik com um link de internet (ou um host crítico na rede) que precisa ser vigiado. O Netwatch testa um IP de referência a cada 30 segundos; nas transições de estado, grava o evento no log.

![Diagrama do episódio 002](imagens/diagrama-netwatch.svg)

## O que este script faz

- Cria uma entrada no Netwatch vigiando um IP (padrão: `8.8.8.8`),
  com teste a cada 30 segundos.
- Quando o host para de responder, grava um aviso no log:
  `QUARTA-MIKROTIK: link DOWN`.
- Quando o host volta a responder, grava no log:
  `QUARTA-MIKROTIK: link UP`.
- Se já existir uma entrada com o mesmo comentário, o script não
  duplica: ele avisa no log e encerra.

## Pré-requisitos

- MikroTik com RouterOS 6.49 ou superior
- Acesso de escrita em Tools > Netwatch e System > Scripts
- Um IP de referência que responda a ping pelo link monitorado

## Comandos

O script completo está em [monitoramento-link.rsc](monitoramento-link.rsc). Para vigiar outro IP, troque o valor de `hostAlvo` no arquivo antes de importar.

## Como aplicar

1. Baixe o arquivo `monitoramento-link.rsc` desta pasta.
2. Envie para o MikroTik (WinBox > Files) e importe:

```routeros
/import file-name=monitoramento-link.rsc
```

Ou cole o conteúdo em System > Scripts e execute uma vez.

## Como verificar

```routeros
/tool netwatch print
/log print where message~"QUARTA-MIKROTIK"
```

A entrada deve aparecer com `status=up` (se o host responde).
Para testar a queda, aponte temporariamente para um IP que não
responde ou desligue o link e aguarde até 30 segundos: o log
deve registrar `link DOWN`. Ao religar, `link UP`.

## Checklist de validação

Resultado real do teste em laboratório, incluindo o que não foi testado: [checklist-validacao.md](checklist-validacao.md).

## Troubleshooting

| Sintoma | Causa provável | Correção |
|---|---|---|
| `status=down` com o link funcionando | O IP alvo não responde a ping ou a rota para ele não usa o link monitorado | Teste `/ping 8.8.8.8` no roteador e confira a rota; troque o alvo se necessário |
| Nenhum registro no log | Script não importado ou entrada já existia (o script não duplica) | Confira `/tool netwatch print` e o log na importação |
| Alertas de queda sem queda real | O alvo caiu, não o link — o Netwatch testa o alvo | Use um alvo estável ou monitore o gateway do provedor |
| Demora para registrar a queda | Intervalo de teste de 30 segundos | Ajuste o `interval` da regra se precisar de detecção mais rápida |

## Rollback

Resumo (detalhes em [rollback.md](rollback.md)):

```routeros
/tool netwatch remove [find comment="quarta-mikrotik-002"]
```

## Validação em laboratório

Testado em 19/12/2026 em laboratório virtual EVE-NG com CHR
(Cloud Hosted Router), RouterOS 6.49.8, sem rede externa.
A regra foi criada com sucesso; como o laboratório não tinha
saída para a internet, o Netwatch detectou o alvo 8.8.8.8
inacessível e gravou no log `QUARTA-MIKROTIK: link DOWN
(8.8.8.8 inacessivel)`, confirmando o caminho de queda.
Em seguida, a regra foi removida (rollback) e a remoção foi
confirmada. O caminho de retorno (link UP) usa o mesmo
mecanismo do Netwatch e pode ser testado em qualquer rede
com internet seguindo o passo "Como verificar".

Evidências: [evidencias/](evidencias/).

> Dica: para vigiar o link de um provedor específico, troque o
> IP alvo pelo gateway desse provedor. Assim o Netwatch testa
> exatamente aquele caminho.
