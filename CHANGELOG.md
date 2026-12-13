# Changelog

## 1.5 — Minecraft Java 26.4

Consolida as alterações acumuladas desde a versão publicada 1.4.3.

### Interface do barril

- Unifica o gerenciamento em uma página de 27 slots: storage em 1–2, cabeça em 5, fuel em 10–11, recursos em 13–15, extração em 22, coleta geral em 24 e retirada em 26. Os slots 19–20 ficam reservados para upgrades futuros.
- Exibe até três tipos de recurso em ordem estável, com quantidade real na lore e coleta individual. O botão de coleta geral mostra uso, capacidade, espaço livre e progresso do armazenamento.
- Exibe velocidade, capacidade, estado e informações de trabalho na cabeça. Minions de trigo e beterraba permitem alternar a coleta de sementes pela cabeça.
- Mostra o estado da extração por baú e o atualiza ao clicar. Atualizações visuais são acionadas por mudanças de estado sempre que possível.
- Remove a antiga página intermediária de itens e seus modelos obsoletos.

### Integridade de itens e acesso compartilhado

- Preserva itens reais depositados no barril antes de reconstruir a interface. Entradas inválidas são devolvidas sem serem transformadas em botões ou descartadas.
- Mantém o barril compartilhado entre jogadores, com validação da página, revisão, identidade do minion e slot a cada ação. Revalida os itens e o espaço do inventário ao efetivar coletas e trocas.
- Corrige inserção, substituição e retirada de fuel e storage; bloqueia retirada de storage que reduziria a capacidade abaixo do conteúdo atual.
- Evita que elementos decorativos e informativos sejam tratados como recursos. Detecta interferências de funis e carrinhos com funil e protege o barril durante a operação do minion.
- Preserva estoque, equipamentos e configurações na retirada do minion e no retorno de itens, inclusive quando o inventário do jogador está parcialmente cheio.

### Armazenamento, produção e automação

- Substitui o armazenamento de um único item por entradas de estoque por tipo, com total persistente. A produção respeita o espaço livre; a coleta individual, a coleta geral e a extração transferem apenas o que cabe, conservando o restante.
- Produz quantidades aleatórias dentro do rendimento configurado e do espaço disponível. Minions com sementes reservam um espaço para elas, com limite `seed_max` definido nos atributos do minion.
- Adiciona extração automática para baús, configurável por minion, e preserva o estado entre recargas.
- Adapta dois slots independentes de fuel e storage. Os bônus de fuel somam até 80% de redução do intervalo entre ações; os combustíveis equipados são persistentes e não são consumidos com o tempo.
- Reorganiza a busca da área de trabalho e a lógica de posicionamento, quebra, plantio, crescimento e colheita para atender os três tipos de minion.

### Minions, receitas e avanços

- Incorpora minions de plantação ao catálogo e ao ciclo de trabalho: trigo, cenoura, batata, beterraba, nether wart, sweet berries, chorus fruit e ametista.
- Adiciona 21 minions com receitas e avanços: calcite, tuff, dripstone, prismarine, magma, packed ice, terracotta, crying obsidian, dirt, mud, soul soil, snow, moss, pale moss, mycelium, podzol, amethyst, beetroot, nether wart, sweet berries e chorus fruit.
- Define blocos de trabalho, intervalos, rendimentos, ferramentas e condições de cultivo dos novos minions. Prismarine pode produzir crystals além de shards; trigo e beterraba podem produzir sementes.
- Adiciona `/function le_minions:minions/admin/give_all` para entregar os 46 minions atuais em duas shulker boxes a um jogador operador, facilitando testes.

### Atualização de mundos

- Mantém as migrações antigas de atributos e tempo de ação e adiciona etapas para o estoque, a interface de 27 slots e os dados de conteúdo. Equipamentos dos slots antigos são movidos antes da nova interface ser aplicada.
- Migra cada minion carregado no `/reload` e cada minion em chunk descarregado quando voltar a carregar. As etapas usam marcadores de esquema para permitir recargas repetidas sem reinicializar dados válidos.
- Adiciona `release_schema:1` para marcar a passagem à 1.5 e atualizar `dp_version` dos minions existentes sem alterar recursos, equipamentos, progresso ou configurações.
- Atualiza o formato anunciado do pacote e a documentação para a versão 1.5.

### Instalação e verificação

1. Faça backup do mundo, substitua a versão anterior do datapack pela pasta ou ZIP desta versão e execute `/reload`.
2. Confira minions já carregados e visite os chunks dos demais para concluir a migração individual.
3. Teste inserção e retirada dos dois slots de fuel e storage, coleta parcial e total, extração, sementes e retirada do minion antes de usar em larga escala.

### Limitações conhecidas

- As 21 novas entradas do catálogo ainda usam uma textura de cabeça provisória. Os avanços de primeiro minion usam uma cabeça genérica.
- A progressão de níveis e o sistema de upgrades dos slots 19–20 ainda não estão implementados.
- A migração preserva configurações antigas; não atribui automaticamente novos atributos de catálogo a minions já existentes, exceto os campos explicitamente tratados pelas etapas de migração.
- As verificações estáticas não substituem os testes de comportamento dentro do Minecraft, especialmente com dois jogadores e minions em chunks descarregados.
