# Como contribuir

Obrigado pelo interesse na Quarta do MikroTik. Este repositório publica um script RouterOS por semana, sempre testado em laboratório antes de ir ao ar.

## Regras de ouro

1. **Nada é publicado como validado sem teste em laboratório.** Se não foi testado, é rascunho — e rascunho não ganha pasta pública (ver [ROADMAP.md](ROADMAP.md)).
2. **Nenhum arquivo existente muda de lugar.** Os links dos episódios já foram divulgados e não podem quebrar.
3. **Sem segredos no repositório**: nada de senhas, chaves, backups reais ou IPs de clientes. Use valores de exemplo e sanitize as evidências.
4. **Todo episódio tem rollback** documentado e testável.

## Propondo um episódio novo

1. Abra uma issue descrevendo o problema, o cenário e o script proposto.
2. Copie o modelo em [`docs/modelos/modelo-episodio/`](docs/modelos/modelo-episodio/) para uma pasta `NNN-nome-do-tema/` na raiz (próximo número livre).
3. Teste em laboratório conforme [`docs/laboratorio.md`](docs/laboratorio.md) e preencha o `checklist-validacao.md` com o resultado real — inclusive o que não foi testado.
4. Registre as evidências sanitizadas em `evidencias/` e o diagrama em `imagens/`.
5. Registre o episódio no tema correspondente em [`docs/temas/`](docs/temas/) e atualize o [ROADMAP.md](ROADMAP.md).
6. Abra o pull request a partir de uma branch própria; não faça merge direto na `main`.

## Correções e melhorias

Correções de documentação e de scripts são bem-vindas via pull request. Se a correção muda o comportamento de um script já validado, descreva no PR como ela foi retestada em laboratório.

## Licença

Ao contribuir, você concorda que sua contribuição seja licenciada sob a [licença MIT](LICENSE) deste repositório.
