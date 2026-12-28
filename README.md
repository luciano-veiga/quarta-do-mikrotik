<img width="1536" height="1024" alt="Quarta do MikroTik, scripts RouterOS semanais testados em laboratório" src="https://github.com/user-attachments/assets/4d199ea9-6754-47c4-99f3-79b29c8ba5bc" />

# Quarta do MikroTik

Scripts reais. Cenários reais. Mais controle para sua rede.

Toda quarta-feira, um script RouterOS novo, testado em laboratório, documentado comando a comando, com verificação e rollback. Feito por quem opera rede de ISP no dia a dia, para quem opera rede de ISP.

## Episódios

| # | Data | Tema | Pasta |
|---|------|------|-------|
| 001 | 19/12/2026 – validado em laboratório virtual (EVE-NG/CHR, RouterOS 6.49.8); restauração do backup pendente de teste | Backup automático de configuração | [001-backup-automatico](001-backup-automatico/) |
| 002 | 19/12/2026 – validado em laboratório virtual (EVE-NG/CHR, RouterOS 6.49.8) | Monitoramento de link com Netwatch | [002-monitoramento-link](002-monitoramento-link/) |

Navegue também por assunto em [docs/temas](docs/temas/) — pastas numeradas por tema apontando para os episódios. O status de cada episódio, incluindo rascunhos ainda não validados, fica no [ROADMAP](ROADMAP.md).

### Conteúdo do episódio 001

- [README do episódio](001-backup-automatico/README.md)
- [Script backup-automatico.rsc](001-backup-automatico/backup-automatico.rsc)
- [Checklist de validação](001-backup-automatico/checklist-validacao.md) · [Rollback](001-backup-automatico/rollback.md) · [Diagrama](001-backup-automatico/imagens/diagrama-backup.svg) · [Evidências](001-backup-automatico/evidencias/)

### Conteúdo do episódio 002

- [README do episódio](002-monitoramento-link/README.md)
- [Script monitoramento-link.rsc](002-monitoramento-link/monitoramento-link.rsc)
- [Checklist de validação](002-monitoramento-link/checklist-validacao.md) · [Rollback](002-monitoramento-link/rollback.md) · [Diagrama](002-monitoramento-link/imagens/diagrama-netwatch.svg) · [Evidências](002-monitoramento-link/evidencias/)

## Como funciona

- Cada episódio fica em sua própria pasta numerada, com README, script `.rsc`, checklist de validação, rollback, diagrama e evidências do teste em laboratório.
- Todo script é testado antes em laboratório virtual (EVE-NG/CHR) ou no laboratório físico — ver [docs/laboratorio.md](docs/laboratorio.md).
- Nada é publicado como validado sem teste; rascunho não ganha pasta pública (ver [ROADMAP](ROADMAP.md)).
- Episódios novos nascem do modelo em [docs/modelos/modelo-episodio](docs/modelos/modelo-episodio/).
- Quer contribuir ou sugerir um tema? Veja [CONTRIBUTING.md](CONTRIBUTING.md).
- Licença: [MIT](LICENSE).

## Laboratório

- MikroTik hEX S — RouterOS 6.49.20
- EVE-NG com CHR — RouterOS 6.49.8 (validação dos episódios 001 e 002)

Detalhes e como reproduzir a validação: [docs/laboratorio.md](docs/laboratorio.md).

## Sobre o autor

**Luciano Veiga da Silva** — Analista de Redes / NOC em ISP, com foco em MikroTik RouterOS, automação e operação de redes.

- LinkedIn: https://www.linkedin.com/in/luciano-veiga-da-silva-7b1a5a1b8
- GitHub: https://github.com/luciano-veiga

## Como rodar

Escolha um episódio na tabela acima, leia o README da pasta e siga o checklist de validação antes de importar o script `.rsc` em laboratório.

## O que este projeto prova

Scripts RouterOS documentados comando a comando, com verificação e rollback, testados em laboratório antes da publicação.

## Evidências

Episódios 001 e 002 validados em laboratório virtual (EVE-NG/CHR, RouterOS 6.49.8), com checklists e rollback em cada pasta.

## Limitações

Validação em laboratório, não em produção; teste no seu cenário e faça backup/export antes de aplicar.

## Status

Série semanal em andamento, com episódios novos às quartas.

## English summary

**Quarta do MikroTik** ("MikroTik Wednesday") is a weekly series of real-world RouterOS scripts for ISP networks. Every Wednesday a new script is published — lab-tested, documented command by command, with verification steps and rollback. Episode 001 covers automated configuration backup (restore test still pending); episode 002 covers link monitoring with Netwatch. Browse by topic in [docs/temas](docs/temas/) and check episode status in the [ROADMAP](ROADMAP.md). Licensed under [MIT](LICENSE).
*Redes inteligentes. Pessoas conectadas.*
