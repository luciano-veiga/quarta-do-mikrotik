# Checklist de validação — NNN Título do episódio

Preencher com o resultado **real** do teste em laboratório. Item não testado fica desmarcado e explicado — nunca marcar por suposição.

- **Ambiente:** [EVE-NG/CHR ou hardware]
- **RouterOS:** [versão exata]
- **Data do teste:** [dd/mm/aaaa]

## Antes de aplicar

- [ ] Backup/export da configuração do laboratório feito.
- [ ] Pré-requisitos do README conferidos.
- [ ] Valores de exemplo (IPs, nomes, senhas) revisados.

## Aplicação

- [ ] Script importado/executado sem erro.
- [ ] Objetos criados conferidos (scripts, scheduler, regras etc.).

## Verificação

- [ ] Comandos de verificação do README executados.
- [ ] Resultado esperado observado.
- [ ] Cenário de falha simulado (quando aplicável) e comportamento conferido.
- [ ] Retorno à normalidade simulado e conferido.

## Rollback

- [ ] Rollback executado em laboratório e configuração restaurada.

## Registro

- [ ] Evidências sanitizadas salvas em `evidencias/` (sem senhas, sem IPs de clientes).
- [ ] Status no README e no ROADMAP atualizado.
- [ ] Pendências/não testado listados abaixo.

## Não testado / pendências

- [liste aqui, ou "nada"]
