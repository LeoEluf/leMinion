# Cell result: 0 unavailable, 1 place/plant, 2 harvest, 3 till, 4 growing.
execute if data entity @s data.leMinions{type:"3"} run return run function le_minions:minions/work/get_grid/check_block/type_3 with entity @s data.leMinions.stats
$execute if block ~ ~ ~ $(block) run return 2
execute unless block ~ ~ ~ minecraft:air run return 0
execute if data entity @s data.leMinions{type:"1"} run return 1
execute if data entity @s data.leMinions{type:"2"} run return run function le_minions:minions/work/get_grid/check_block/type_2
return 0
