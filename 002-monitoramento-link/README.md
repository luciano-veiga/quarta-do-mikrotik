# Episódio 002 — Monitoramento de link com Netwatch

Status: validado em laboratório virtual (EVE-NG/CHR, RouterOS 6.49.8) em 19/12/2026.

## O problema

No NOC, descobrir que um link caiu só quando o cliente liga é tarde demais.
O MikroTik tem uma ferramenta simples para vigiar um host: o **Netwatch**.
Ele faz ping periódico em um IP e executa um script quando o host
responde (up) ou para de responder (down).

## O que este script faz

- Cria uma entrada no Netwatch vigiando um IP (padrão: `8.8.8.8`),
  com teste a cada 30 segundos.
- Quando o host para de responder, grava um aviso no log:
  `QUARTA-MIKROTIK: link DOWN`.
- Quando o host volta a responder, grava no log:
  `QUARTA-MIKROTIK: link UP`.
- Se já existir uma entrada com o mesmo comentário, o script não
  duplica: ele avisa no log e encerra.

## Antes de rodar

1. Edite a variável `hostAlvo` no script para o IP que você quer
   vigiar (gateway do provedor, IP do outro lado do enlace, etc.).
2. Faça um backup manual antes de qualquer teste:
   `/system backup save name=antes-episodio-002`

## Como rodar

1. Envie o arquivo `monitoramento-link.rsc` para o roteador (Files).
2. No terminal: `/import file-name=monitoramento-link.rsc`

## Como verificar

```
/tool netwatch print
/log print where message~"QUARTA-MIKROTIK"
```

Para testar a queda em laboratório, desative a rota/interface que
alcança o host vigiado e observe o log registrar o DOWN; reative e
observe o UP.

## Rollback

```
/tool netwatch remove [find comment="quarta-mikrotik-002"]
```

## Validação em laboratório

Validado em 19/12/2026 em laboratório virtual EVE-NG, nó CHR com
RouterOS 6.49.8 (identidade PTT_SP-AS26162), com backup de segurança
antes do teste (`antes-episodio-002.backup`):

- Entrada Netwatch criada vigiando 8.8.8.8 a cada 30s; sem rede externa
  no nó, o log registrou a criação e o `link DOWN`.
- Rodar o script de novo não duplicou a entrada: o log avisou que ela
  já existia e nada foi alterado.
- Apontando a entrada para um IP local do próprio roteador, o log
  registrou `link UP`; voltando para 8.8.8.8, registrou `link DOWN`
  de novo, validando a transição completa.
- Rollback removeu a entrada e `/tool netwatch print` ficou vazio.

Aprendizado do teste: o Netwatch já nasce em DOWN e dispara o
down-script imediatamente na criação quando o host não responde,
antes de completar o primeiro interval de 30s. O primeiro log de
DOWN pode vir junto com o de criação, sem ser erro.

## Ideias para os próximos episódios

- 003: backup com envio por e-mail (complemento do episódio 001)
- 004: failover simples com rotas recursivas
- 005: lista de clientes PPPoE ativos no log, uma vez por dia
- 006: proteção básica contra força bruta no WinBox/SSH
