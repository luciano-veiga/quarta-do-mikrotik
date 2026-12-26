# Laboratório

Nenhum episódio da Quarta do MikroTik é publicado como validado sem passar por laboratório. Este documento descreve os ambientes usados e como reproduzir a validação.

## Ambientes

| Ambiente | Uso | Observações |
|---|---|---|
| EVE-NG com CHR (Cloud Hosted Router) | Validação principal dos episódios | Episódios 001 e 002 validados em RouterOS 6.49.8, em 19/12/2026. |
| MikroTik hEX S (hardware) | Laboratório físico | RouterOS 6.49.20, conforme o README principal. |

> A versão exata do RouterOS de cada validação fica registrada no README e no `checklist-validacao.md` do episódio. Se a sua versão for diferente, teste antes de aplicar em produção.

## Como reproduzir a validação de um episódio

1. Suba um CHR no EVE-NG (ou use um MikroTik de laboratório) com a versão de RouterOS indicada no episódio.
2. Faça backup/export da configuração inicial do laboratório.
3. Aplique os comandos do README do episódio, na ordem.
4. Execute os comandos de verificação e compare com o resultado esperado.
5. Simule o cenário de falha descrito (quando houver) e o retorno à normalidade.
6. Execute o `rollback.md` do episódio e confirme que a configuração voltou ao estado inicial.
7. Registre o resultado no `checklist-validacao.md`, incluindo o que **não** foi testado.

## Evidências

As evidências de cada validação ficam em `evidencias/`, dentro da pasta do episódio, sempre sanitizadas: sem senhas, sem chaves e sem IPs ou nomes de clientes reais.

## Pendência conhecida

A restauração do backup do episódio 001 ainda não foi testada em laboratório. Até lá, o status do episódio é "validado, com pendência" (ver [ROADMAP](../ROADMAP.md)).
