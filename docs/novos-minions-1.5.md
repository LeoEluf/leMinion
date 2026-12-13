# Novos minions — LeMinions 1.5

Os 21 minions abaixo estão no catálogo, receitas e avanços. Cenoura e batata continuam com os registros existentes. O datapack não possui níveis nem custos de evolução; esta versão balanceia receita, intervalo e rendimento.

| Minion | Tipo | Recursos | Bloco de trabalho | Ticks/ação | Rendimento | Receita | Observação |
|---|---:|---|---|---:|---:|---|---|
| Calcite | 1 | calcite | calcite | 600 | 1 | 4 calcite + 4 amethyst_shard + stone_pickaxe |  |
| Tuff | 1 | tuff | tuff | 400 | 1 | 4 tuff + 4 cobblestone + stone_pickaxe |  |
| Dripstone | 1 | pointed_dripstone | dripstone_block | 900 | 1 | 4 dripstone_block + 4 pointed_dripstone + iron_pickaxe |  |
| Prismarine | 1 | prismarine_shard + prismarine_crystals (1/4 com espaço) | prismarine | 1800 | 1 | 4 prismarine + 4 prismarine_crystals + diamond_pickaxe |  |
| Magma | 1 | magma_cream | magma_block | 900 | 1 | 4 magma_block + 4 magma_cream + iron_pickaxe |  |
| Packed Ice | 1 | packed_ice | packed_ice | 1200 | 1 | 4 packed_ice + 4 ice + iron_pickaxe |  |
| Terracotta | 1 | terracotta | terracotta | 400 | 1 | 4 terracotta + 4 clay_ball + stone_pickaxe |  |
| Crying Obsidian | 1 | crying_obsidian | crying_obsidian | 3000 | 1 | 4 crying_obsidian + 4 obsidian + diamond_pickaxe |  |
| Dirt | 1 | dirt | dirt | 200 | 1 | 4 dirt + 4 grass_block + wooden_shovel |  |
| Mud | 1 | mud | mud | 500 | 1 | 4 mud + 4 dirt + stone_shovel |  |
| Soul Soil | 1 | soul_soil | soul_soil | 300 | 1 | 4 soul_soil + 4 soul_sand + stone_shovel |  |
| Snow | 1 | snow_block | snow_block | 300 | 1 | 4 snow_block + 4 snowball + stone_shovel |  |
| Moss | 1 | moss_block | moss_block | 450 | 1 | 4 moss_block + 4 bone_meal + stone_shovel |  |
| Pale Moss | 1 | pale_moss_block | pale_moss_block | 900 | 1 | 4 pale_moss_block + 4 moss_block + iron_shovel |  |
| Mycelium | 1 | mycelium | mycelium | 800 | 1 | 4 mycelium + 4 brown_mushroom + iron_shovel |  |
| Podzol | 1 | podzol | podzol | 600 | 1 | 4 podzol + 4 spruce_sapling + stone_shovel |  |
| Amethyst | 3 | amethyst_shard | small_amethyst_bud[facing=up] | 500 | 1 | 4 amethyst_block + 4 amethyst_shard + iron_pickaxe | Base budding_amethyst; 3 etapas de crescimento. |
| Beetroot | 3 | beetroot + beetroot_seeds (1–3) | beetroots | 300 | 1 | 4 beetroot + 4 beetroot_seeds + iron_hoe |  |
| Nether Wart | 3 | nether_wart | nether_wart | 450 | 1 | 4 nether_wart_block + 4 nether_wart + iron_hoe | Base soul_sand. |
| Sweet Berries | 3 | sweet_berries | sweet_berry_bush | 400 | 2 | 4 sweet_berries + 4 dirt + iron_hoe | Base dirt/grass_block; arbusto preservado. |
| Chorus Fruit | 3 | chorus_fruit | chorus_flower[age=5] | 900 | 1 | 4 end_stone + 4 chorus_fruit + diamond_hoe | Base end_stone; flor age=5 sem expansão. |

## Obtenção

Descubra a receita pelo avanço correspondente ou, como operador, use:

    /function le_minions:minions/admin/give {type:"1",material:"dirt"}
    /function le_minions:minions/admin/give {type:"3",material:"beetroot"}

Substitua tipo e material pela tabela. O comando usa a mesma criação de item da receita e exige que a preparação de transferência após /reload tenha terminado.

## Cabeças

TODO HEAD_TEXTURE: as 21 entradas novas do catálogo usam temporariamente a textura de cobblestone. Substitua o campo profile em bootstrap/catalog/type_1.mcfunction ou type_3.mcfunction. Os avanços de primeiro minion usam uma cabeça genérica.

## Migração

Cada marcador recebe content_schema:1. Trigo antigo recebe stats.seed_item apenas se estiver ausente. Estoque, tempo, progresso, combustível, armazenamento e configurações não são substituídos. Minions em chunks descarregados são atualizados ao carregar.

## Testes no Minecraft

1. Execute /reload e confira as 21 receitas e avanços.
2. Crie um exemplar de cada minion e confira cabeça, ferramenta, bloco e recurso.
3. Teste ametista sobre budding_amethyst e acompanhe pequeno → médio → grande → cluster.
4. Teste wart sobre soul_sand, berries sobre dirt e grass_block, e chorus sobre end_stone; confira que nada cresce fora da área.
5. Confira os dois recursos de Prismarine e Beetroot na interface, coleta individual, coleta total e extração.
6. Alterne sementes pela cabeça no trigo e na beterraba; outros minions não devem mostrar a ação.
7. Recarregue um mundo antigo com minions em chunks carregados e descarregados; repita /reload e confira todos os dados.
