<img width="1536" height="1024" alt="ChatGPT Image 16 de set  de 2026, 11_20_42" src="https://github.com/user-attachments/assets/4d199ea9-6754-47c4-99f3-79b29c8ba5bc" />
# quarta-do-mikrotik

# Contexto do Projeto: MikroTik Scripts Semanal

## 1. Ideia central

Repositório GitHub com scripts RouterOS/MikroTik reais e testados, publicados um por vez, em uma cadência semanal fixa ("dia do script"). Cada script é documentado com contexto completo (para que serve, como usar, quando usar) e acompanhado de um post no LinkedIn no mesmo dia.

Inspiração: comparação entre dois repositórios existentes no nicho —
- **Grafana-Mikrotik** (IgorKha): stack coesa, bem documentada, mas fechada/estática.
- **Scripts-MikroTik** (misterkrittin): grande alcance de busca (30+ scripts avulsos, nomes descritivos), mas sem curadoria, sem teste documentado, sem contexto de uso.

O diferencial deste projeto é unir os dois: alcance de busca + credibilidade de engenharia (script testado de verdade, com evidência).

## 2. Endereço de onde vêm os scripts

Os scripts **não são copiados de repositórios de terceiros** — vêm do próprio laboratório de Luciano, já em operação:

- **Equipamento físico**: MikroTik hEX S, RouterOS 6.49.20 (long-term), hostname `HomeLab`, IP de gerência `192.168.88.1`.
- **Repositório-fonte da prática**: [[isp-observability-lab|homelab-monitoring]] (github.com/luciano-veiga/homelab-monitoring), onde os cenários já foram configurados e resolvidos com troubleshooting real:
  - PPPoE client WAN com `Default Route Distance = 2` (teste paralelo sem derrubar produção)
  - Regra de firewall SNMP (accept explícito antes do drop all, community habilitada)
  - Habilitação de IPv6 / DHCPv6 Client
  - Roteamento estático borda/core (RB2 recebe link do provedor, RB1 mantém LAN, sub-rede de trânsito /30)
- **Repositório relacionado já existente**: `mikrotik-failover-generator` ("RouterForge NOC") — gerador client-side de configuração de failover MikroTik. Vale decidir se o novo repositório de scripts semanais fica separado ou se essa série passa a alimentar a pasta `scripts/` que já estava planejada dentro do RouterForge NOC, para não fragmentar o portfólio em repositórios parecidos.

## 3. Como testar cada script antes de publicar

Reaproveitando o padrão já validado no observability lab (nada é considerado concluído sem teste e evidência):

1. **Aplicar no equipamento real** (hEX S ou outro MikroTik do laboratório), nunca só descrever de memória.
2. **Testar o cenário de falha/uso real**, não só a configuração estática — ex: desconectar o link principal e confirmar failover, gerar carga e observar o comportamento, etc.
3. **Capturar saída de comando** que prove o resultado (`/ip route print`, `/interface print`, `ping`, `/log print`, conforme o script).
4. **Documentar o troubleshooting real**, se houver — os "erros no meio do caminho" são o que dá credibilidade e ensina mais do que o script pronto.
5. **Registrar versão do RouterOS testada** — comportamento muda entre v6 e v7.
6. **Fazer rollback testado também**: exportar a config antes (`/export file=antes`) e depois (`/export file=depois`), para provar que o script é reversível.

## 4. Como criar imagens do script em funcionamento

Opções concretas, do mais simples ao mais rico:

- **Winbox / terminal**: print de tela mostrando o comando sendo executado e o resultado (ex: `/ip route print` mostrando a rota assumida via PPPoE).
- **Carbon (carbon.now.sh)**: gera imagem estilizada do código do script (syntax highlight, tema escuro), boa para o post do LinkedIn e para o topo do README de cada script — mantém a estética NOC/terminal (verde/ciano) já usada nos outros projetos.
- **Asciinema**: gravação de terminal (como já foi usado no repositório Grafana-Mikrotik para o script de deploy) — ótimo para mostrar o script rodando do início ao fim, embutido no README via GIF ou link.
- **Grafana/Zabbix "antes e depois"**: quando o script tem efeito mensurável (ex: failover, alerta), um print do dashboard mostrando o evento real (igual já é feito nos runbooks do observability lab) é a evidência mais forte que existe.
- **Diagrama de topologia** (quando o script envolve mais de uma interface/rede): mesmo que simples, ajuda a visualizar o cenário antes de mostrar o código.

## 5. Estrutura sugerida do repositório

```
mikrotik-scripts/
├── README.md                  (índice: script | cenário | data de publicação)
├── scripts/
│   ├── pppoe-client-failover/
│   │   ├── script.rsc
│   │   └── README.md          (para que serve / como usar / quando usar / testado em / cuidados)
│   ├── static-routing-borda-core/
│   ├── ipv6-dhcpv6-client/
│   └── firewall-snmp-accept/
```

## 6. Cadência semanal

- Um script novo publicado no repositório + post no LinkedIn, sempre no mesmo dia da semana (quarta-feira sugerida por engajamento).
- Produzir com folga: ter 1–2 scripts prontos antes de começar a série, para não comprometer a qualidade por causa do prazo semanal.



https://github.com/misterkrittin/Scripts-MikroTik
- Formato replicável do post: título ("🔧 Script da semana: [nome]"), problema resolvido, imagem/print do script funcionando, link para o README completo, CTA leve para a próxima semana.
