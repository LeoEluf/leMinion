# Mapa de funcionamento dos minions

> Este mapa registra a arquitetura v1.4.3. A partir da v1.4.5, a interface usa uma página de 27 slots; veja [a interface atual e a migração](README.md#-barrel-interface).

LeMinions v1.4.3, alvo declarado Minecraft Java 26.4, formato de datapack 129.0. O mapa cobre os 104 arquivos de `data/le_minions/function/minions/` e os recursos externos que entram nos fluxos principais. Os caminhos abaixo são relativos a [`data/le_minions/`](data/le_minions/). Nas sequências, os nomes das funções omitem a extensão `.mcfunction`.

## 1. Inicialização e ciclo por tick

[Tags vanilla de load e tick](data/minecraft/tags/function/) → [`function/load`](data/le_minions/function/load.mcfunction) e [`function/tick`](data/le_minions/function/tick.mcfunction).

1. `load` cria objetivos e constantes, popula os catálogos de materiais e upgrades, registra a versão e chama `bootstrap/transfer/request`.
2. `request` zera `#transfer_ready` e força o carregamento do chunk em X/Z 99999 no Overworld. `prepare` reagenda a si mesma em 1 tick enquanto a posição estiver descarregada, instala uma shulker amarela em `99999 -64 99999` e bedrock acima, e marca a transferência como pronta quando a shulker está presente. Esse bloco de serviço recebe itens temporariamente para entrega ou devolução.
3. `tick` retorna antes de qualquer processamento enquanto a transferência não estiver pronta. Depois processa os markers provisórios de instalação, os markers ativos, a expiração das mensagens de texto e os triggers de configuração, nessa ordem. Por fim remove itens de interface caídos, limpa esses itens do inventário dos jogadores com `clear` e habilita novamente o trigger.
4. `main_marker` roda **como o marker ativo e na posição dele**. Nesta ordem, limpa ícones de um hopper que tenha ocupado a posição do barril, garante um barril voltado para cima, verifica migração, avança o setup, trata hoppers e carrinhos próximos, recalcula a capacidade se o cache estiver ausente, avança a animação e chama `can_work` quando há capacidade. Só depois testa a presença de jogador para tratar a interface.
5. `can_work` decrementa o temporizador se positivo e inicia o trabalho quando chega a zero e o setup saiu. A condição de jogador próximo controla a UI. O trabalho segue para markers alcançados pelo seletor do tick, sujeito ao carregamento e processamento de entidades do jogo.

Arquivos de referência: [bootstrap](data/le_minions/function/bootstrap/), [main_marker](data/le_minions/function/minions/main_marker.mcfunction), [barrel](data/le_minions/function/minions/barrel.mcfunction), [while_setup](data/le_minions/function/minions/while_setup.mcfunction), [can_work](data/le_minions/function/minions/can_work.mcfunction).

## 2. Obtenção e instalação

1. Os advancements `advancement/minions/type_N/MATERIAL/start.json` concedem receitas a partir de critérios de inventário. Os respectivos `minion.json` registram o craft. A receita retorna um ovo com `minecraft:entity_data` de **marker provisório** e passa `spawn_egg`, `type`, `material` e `time_action` em `data`.
2. O tick seleciona markers com `leMinions.minion_setup` sem `leMinions.minion`. Chama `new/start with entity @s data`. A função reposiciona o provisório com `execute align xyz run tp`. As instruções seguintes usam a posição de execução herdada da chamada original, pois não há um novo `at @s` após o teleporte nessa sequência.
3. Validação na posição de execução: exige `air`, um barril imediatamente abaixo e ausência de minion ativo em até 2 blocos. Em caso de falha, `new/unable` toca o som, chama `item/spawn` para devolver o ovo e elimina o marker provisório.
4. Se o barril tiver itens, `new/barrel_items` copia o conteúdo para uma shulker temporária, usa `loot spawn ... mine` para soltá-lo e restaura a posição temporária para ar.
5. `new/start` invoca um marker ativo, um armor stand e um text display. Atribui o mesmo `leMinions.id` aos três via contador `.global`. O marker recebe o payload do ovo, estatísticas de catálogo, capacidade inicial de 64, estoque zero, eficiência zero, altura de trabalho relativa `-1` e timer inicial de 100 ticks. `new/set_armorstand` aplica ferramenta, cabeça e cores. O display mostra a saudação por 100 ticks.
6. Abre e grava a página principal no barril, retira as tags temporárias e mata o provisório. Em tick posterior, `while_setup` vê timer zero, retira a tag de setup e carrega o intervalo de ação. A partir daí uma ação de trabalho depende da contagem desse intervalo.

Referências: [receitas](data/le_minions/recipe/minions/), [advancements](data/le_minions/advancement/minions/), [new/start](data/le_minions/function/minions/new/start.mcfunction), [new/](data/le_minions/function/minions/new/), [item/](data/le_minions/function/minions/item/).

## 3. Produção, grade e estoque

`can_work → work/start → get_grid/start → get_grid/loop → check_block/start → check_block/check`

1. A varredura visita uma grade horizontal de 5 × 5, de −2 a +2 em X e Z, no Y relativo `data.leMinions.pos.y`. Exclui o centro e ignora posições descarregadas. Cada posição válida gera `{x,y,z,block}` em `le_minions:stats get_grid.grid`.
2. `block:1` indica o bloco alvo exato. `block:0` indica ar elegível para colocação. `block:-1` fica fora da lista. O tipo 1 aceita `air`; o tipo 2 também exige que o bloco imediatamente abaixo difira do ID `air`. O teste concreto de suporte é `unless block ... air`, embora a interface mencione bloco sólido. Um alvo já presente é classificado antes do teste de suporte.
3. `get_grid/end` reinicia o timer e atualiza a mensagem de falta de espaço conforme a lista esteja vazia. A grade vazia impede a escolha nessa tentativa.
4. `get_work` chama `filter_grid`, que **remove** o valor recebido. Na tentativa de colocar elimina `block:1`, sobrando os espaços `0`. Se não sobrar nenhum, tenta quebrar removendo `block:0`. Uma posição disponível é usada diretamente; com várias, `choose_random` sorteia um índice. Assim, a prioridade é preencher os espaços elegíveis antes de quebrar.
5. `select_block` reúne coordenadas, ID do bloco, quantidade, som e ação em `final_block`. `finish/choose` agenda a pose, toca o som se habilitado e chama por macro `finish/place` ou `finish/break`. `place` usa `setblock`. `break` reconfirma o alvo, substitui por ar e só credita o rendimento fixo se a alteração retorna sucesso. A quebra invalida a capacidade e atualiza o barril imediatamente quando a página de itens está aberta.
6. O estoque é um contador no marker, associado ao ID `stats.item`. `storage/check → stats/get_stats → stats/block_count` calcula a condição `item_count ≤ max_storage − stats.count`. Sem espaço para o rendimento da próxima quebra, **todo o ciclo de trabalho** trava, inclusive a colocação e o avanço do timer. A capacidade fica em cache como 0 ou 1 e é invalidada por produção, coleta, alteração de armazenamento e migração. As transições chamam `storage/full` ou `storage/not_full` para atualizar mensagem e pose.

Referências: [work/start](data/le_minions/function/minions/work/start.mcfunction), [varredura](data/le_minions/function/minions/work/get_grid/), [seleção e execução](data/le_minions/function/minions/work/), [capacidade](data/le_minions/function/minions/storage/check.mcfunction).

### Catálogo e cadência

Intervalos-base extraídos das receitas. Cada intervalo permite **uma ação**, colocação ou quebra. As estatísticas de bloco, item e rendimento vêm de [type_1](data/le_minions/function/bootstrap/catalog/type_1.mcfunction) e [type_2](data/le_minions/function/bootstrap/catalog/type_2.mcfunction). IDs de bloco e item na tabela omitem `minecraft:`.

| Tipo | Material | Bloco → item | Por quebra | Ticks por ação |
|---|---|---|---:|---:|
| 1 | basalt, blackstone, cobblestone, netherrack, soul_sand, obsidian | Mesmo ID | 1 | 200; obsidian 600 |
| 1 | endstone | end_stone → end_stone | 1 | 200 |
| 1 | clay | clay → clay_ball | 4 | 400 |
| 1 | glowstone | glowstone → glowstone_dust | 4 | 500 |
| 1 | coal | coal_ore → coal | 1 | 600 |
| 1 | copper | copper_ore → raw_copper | 1 | 900 |
| 1 | iron | iron_ore → raw_iron | 1 | 1200 |
| 1 | redstone | redstone_ore → redstone | 1 | 1800 |
| 1 | quartz | nether_quartz_ore → quartz | 1 | 2100 |
| 1 | gold | gold_ore → raw_gold | 1 | 2400 |
| 1 | lapis | lapis_ore → lapis_lazuli | 1 | 2400 |
| 1 | emerald | emerald_ore → emerald | 1 | 5400 |
| 1 | diamond | diamond_ore → diamond | 1 | 6000 |
| 1 | netherite | ancient_debris → ancient_debris | 1 | 8400 |
| 2 | gravel, sand, red_sand | Mesmo ID | 1 | 200 |

Com 24 posições válidas, inicialmente vazias e estáveis, a primeira quebra ocorre na 25ª ação, após preencher as 24. Uma vez preenchida a grade, sem mudanças externas, cada quebra abre um espaço que a ação seguinte preenche. Nesse regime o rendimento por par de ações é `stats.count`.

## 4. Interface no barril e identificação do jogador

O barril contém a representação da página em itens físicos. Os ícones têm `minecraft:custom_data.leMinions`: `empty` para decoração e `cmd` para ações. A página é compartilhada pelos jogadores que acessam o mesmo minion. O estado guardado no marker inclui `ui.page`, `ui.mask`, `ui.previous` e `ui.upgrades`.

| Página | Slots e controles |
|---|---|
| `root` | Cabeça com layout, intervalo e capacidade no 4. Armazenamento em 10/11. Combustível em 13/14. Itens produzidos no 16. Recolher minion no 26. |
| `items` | Até 15 pilhas nos slots 2–6, 11–15 e 20–24. Voltar no 18. Coletar tudo no 25. |

1. `pages/*/open` define a página e a função que gera sua máscara. `ui/refresh → ui/get_mask → pages/*/mask → ui/load_page` monta a representação, grava `Items` no barril, relê o resultado e grava o snapshot `ui.previous`. `load_page` usa o bloco da posição de execução.
2. Com jogador a até 10 blocos **do marker**, `check_player/is_close` lê `Items`, compara com o snapshot pelo sucesso de `data modify` e chama `ui/on_change` posicionado no barril. Sem jogador nesse raio, `is_far` reabre `root` se outra página estiver ativa.
3. `ui/get_player` tenta achar, na ordem, um jogador com ícone no cursor, inventário, hotbar ou container. Cada consulta usa jogadores próximos ordenados pela distância da posição da UI. O selecionado recebe a tag temporária global `this_player`.
4. `ui/on_change` separa da lista atual os itens sem marca de UI. Se houver entrada, chama `on_input` antes de considerar cliques. Sem entrada, reinsere uma cópia dos slots anteriores com `prev:1b`: a lista de cópias que entram no barril serve para inferir lacunas. Um único candidato após o filtro de decoração pode virar clique. `on_click` exige jogador marcado perto e executa o `cmd` via `function/run_cmd`, mantendo o marker como executor. A página é regenerada se o marker continuar com a tag `working`.
5. Em `on_input`, se a busca não identificou jogador, há fallback apenas quando existe exatamente um jogador no raio da UI. Com jogador identificado e página `root`, verifica os quatro slots de upgrade. O restante volta via `ui/return` e bloco de transferência. Sem destinatário, `ui/drop_input` solta cada entrada acima do barril. Os fluxos normais regeneram a página e limpam `this_player`.

Referências: [check_player](data/le_minions/function/minions/check_player/), [on_change](data/le_minions/function/minions/ui/on_change.mcfunction), [get_player](data/le_minions/function/minions/ui/get_player.mcfunction), [on_input](data/le_minions/function/minions/ui/on_input.mcfunction), [on_click](data/le_minions/function/minions/ui/on_click.mcfunction), [páginas e máscaras](data/le_minions/function/minions/ui/pages/).

## 5. Coleta, upgrades e retirada do minion

**Coleta.** `items_display/start → loop → case_64/case_default → set_item` fatia o contador em pilhas de até 64 e grava em cada ícone a quantidade e o item de `get_item`. A coleta de uma pilha verifica saldo, executa `give` e só debita se o comando reportar sucesso. `collect_all/start → give` tenta entregar o saldo em uma única chamada, zera o contador após sucesso e invalida a capacidade. A UI usa 960 como teto visual de referência (64 de base + 448 + 448). [Itens na UI](data/le_minions/function/minions/ui/pages/items/items_display/), [coleta por pilha](data/le_minions/function/minions/ui/action/get_item.mcfunction), [coleta total](data/le_minions/function/minions/ui/action/collect_all/).

**Armazenamento.** `models/root/check → action/upgrades/storage/start → insert` lê o item do slot desocupado e valida o ID no catálogo. Valores adicionais por slot: hopper 128, chest 192, barrel 256, trapped chest 320, ender chest 384 e shulker box 448. Para shulker, usa o ID genérico no lookup e mantém o ID real em `shulker_box_id`. O registro instalado guarda ID e metadados do catálogo, descartando os componentes do item consumido. `update_return_item` consome uma unidade do lote e deixa o saldo para devolução. Ao clicar no ícone instalado, `storage/remove/start` subtrai a capacidade, devolve o bloco e, se necessário, entrega o excedente e ajusta o estoque ao novo máximo. Esse caminho ajusta o contador após a tentativa de `give` sem conferir o sucesso como na coleta. [Inserção e retirada de capacidade](data/le_minions/function/minions/ui/action/upgrades/storage/).

**Combustível.** O fluxo equivalente em `action/upgrades/fuel/` soma a eficiência dos slots 13 e 14. Charcoal dá 2%, coal 4%, coal block 6%, heart of the sea 8%, nether star 10% e dragon egg 40%. São modificadores instalados e devolvidos por clique. `update_time_action` calcula o intervalo a partir de `stats.time_action × (1 − eficiência/100)`, usando inteiros com escala de décimos no cálculo. Guarda um float em NBT, converte o score para ticks inteiros e limita o timer atual ao novo intervalo se ele estiver acima. A retirada subtrai a eficiência do slot e recalcula. A inserção ainda tem um `say` com ID, slot e quantidade. [Fluxos de combustível](data/le_minions/function/minions/ui/action/upgrades/fuel/), [catálogo de upgrades](data/le_minions/function/bootstrap/catalog/upgrades.mcfunction).

**Retirada do minion.** O botão do slot 26 desloca a execução um bloco acima do barril e chama `remove/start`. A função copia o tempo-base de `stats.time_action`, solta o ovo via `item/spawn`, limpa o barril, remove `working` e monta uma shulker temporária na posição do minion. Insere os upgrades por ID e a produção via loot table `minions/items`, que lê `#items` e usa `structure_void` como item intermediário antes da substituição pelo ID do produto. Solta os conteúdos via `loot spawn ... mine`, volta a posição para ar e mata armor stand e display pelo ID compartilhado, depois o marker. O ovo recriado leva tipo, material e tempo-base. Na instalação seguinte, estoque, eficiência e capacidade começam pelos padrões. [Retirada](data/le_minions/function/minions/ui/action/remove/start.mcfunction), [loot table](data/le_minions/loot_table/minions/items.json), [recriação do ovo](data/le_minions/function/minions/item/create.mcfunction).

## 6. Apresentação, proteção da interface e migração

- **Animação e som.** `work/finish/choose` escreve a macro da ação e inicia o score em 15. `animation/loop` decrementa antes de executar, aplica quadros entre 14 e 5 e reseta a pose ao chegar a 1. Colocação usa o braço esquerdo e quebra usa o direito. A rotação, quando ligada, ocorre no primeiro quadro em direção ao alvo. Estoque cheio aplica pose ociosa e cancela a animação. Os controles `config` de 100/101/102 alteram som, animação e rotação globais, com padrão ligado na inicialização. [Animação](data/le_minions/function/minions/animation/), [configuração](data/le_minions/function/config/).
- **Mensagens.** `display/time` aplica texto com timer próprio no text display, que o tick decrementa. `display/no_time` desarma o timer e mantém o texto até outra atualização. `display.space` e `display.storage_full` registram as condições no marker. Ao liberar capacidade, `storage/not_full` volta à mensagem de espaço se essa condição estiver registrada. [Display](data/le_minions/function/minions/display/).
- **Barril e automação.** `barrel` reinstala `barrel[facing=up]` se o bloco abaixo do marker divergir e tenta eliminar o drop de barril próximo. `main_marker` inspeciona hoppers dois e três blocos abaixo do marker e carrinhos com hopper próximos do barril. Os handlers removem os ícones que escaparam da UI e tentam reconstruir a máscara quando há jogador próximo. No carrinho, a tentativa de refresh usa seletor de marker com `distance=..0`, dependente da origem de execução após os deslocamentos. Esses fluxos filtram ícones do menu. A entrega de produção ocorre nas ações de coleta ou retirada descritas acima. [Manutenção do barril](data/le_minions/function/minions/barrel.mcfunction), [handlers de transferência](data/le_minions/function/minions/ui/block_transfer/).
- **Migração.** `update/check` compara o campo NBT com `dp_version.version`, cujo valor é `1.4`; o texto de release é `1.4.3`. Se divergir, `update/get_version` anuncia, recarrega as estatísticas de catálogo, reseta a capacidade, impõe `NoGravity` no armor stand associado, remove a flag de espaço, aplica tempo-base de 400 ticks para clay/glowstone, regrava o layout, atualiza a UI e grava a versão. Glowstone criado pela receita atual recebe 500 ticks. Para os demais materiais, `changes/stats` troca o composto inteiro de stats e essa sequência não restaura explicitamente `stats.time_action`, que é lido pelo cálculo de combustível e pela retirada. [Migração](data/le_minions/function/minions/update/), [versão](data/le_minions/function/bootstrap/messages.mcfunction).

## 7. Estado e referências para revisão futura

| Onde | O que guarda | Escritas principais |
|---|---|---|
| Marker, `data.leMinions` | Identidade do item, material, tipo, posição relativa, versão, estatísticas, estoque, capacidade máxima, eficiência, UI, flags e comando de animação | `new/start`, `work/finish/break`, `ui/action/*`, `update/*` |
| Scoreboards por entidade | ID compartilhado, intervalo efetivo, timer, capacidade em cache, quadro de animação | Setup, trabalho, GUI, animação; o display tem timer independente no mesmo objetivo |
| `le_minions:stats` | Catálogos e versão, cópia de trabalho do marker, grade, escolha de alvo, dados de upgrade e transferência | Bootstrap, trabalho, stats, item e upgrades |
| `le_minions:ui` | Inventários corrente/anterior, máscara, entrada, dados para renderizar e devolver itens | `check_player/is_close`, `ui/*` |
| Mundo | Barril real e seu inventário, blocos produzidos, entidades visuais, bloco de transferência compartilhado | Setup, trabalho, UI, retirada e bootstrap |
| Scores e tags globais | Temporários `#...`, contador `.global`, configuração, `#transfer_ready`, identificação transitória `this_player` | Bootstrap e rotinas chamadas dentro de cada tick |

Pontos concretos para observar em uma fase de testes:

- **Custo.** Cada marker ativo é visitado por tick. A varredura chega a 24 posições por ação, e a comparação do inventário ocorre por tick elegível com jogador próximo. Hoppers e migração têm verificações no dispatcher mesmo sem página aberta.
- **Multiplayer.** As listas temporárias e `this_player` são compartilhadas. A escolha do jogador é inferida pela presença de ícones e pela proximidade em um snapshot. Casos representativos são dois jogadores no mesmo barril, dois barris vizinhos e vários slots mudando entre ticks.
- **Ciclo de contêineres e entrega.** Os casos com mais diferença entre caminhos são devolução sem jogador, remoção de upgrade abaixo do estoque, shulker com conteúdo, retirada de minion cheio e reconstrução do barril durante interação.
- **Compatibilidade de estado.** Um minion migrado com combustível ou prestes a ser recolhido percorre os leitores de `stats.time_action`. O tempo de glowstone instalado pela receita e o aplicado pela migração vêm de arquivos diferentes.
- **Entradas sem chamada interna localizada.** `item/give.mcfunction` monta e entrega um ovo a `@s`, mas as entradas de obtenção encontradas são as receitas e as chamadas de `item/spawn` para devolução. `fuel/remove/return_item.mcfunction` não apareceu na rota ativa de retirada de combustível, que usa `upgrades/give`. As funções de pose e de finalização de trabalho são chamadas por macros com nomes derivados de `place` ou `break`.

## Verificação

O utilitário da skill verificou estrutura básica e sintaxe JSON dos 199 arquivos do datapack. O rastreio de chamadas incluiu referências literais, botões embutidos nas máscaras e os destinos dinâmicos identificados pela leitura das macros. A menção a `ui/models/pickaxe` aparece apenas em comentário. Esta é uma análise estática. Ordem observável no jogo, interação simultânea e entrega com inventário cheio continuam sem teste em execução.
