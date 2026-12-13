$execute if block ~ ~-1 ~ $(soil) if block ~ ~ ~ $(ready) run return 2
execute if data entity @s data.leMinions.stats.grow2 store result score #growth_stage leMinions.temp run function le_minions:minions/work/get_grid/check_block/growth with entity @s data.leMinions.stats
execute if data entity @s data.leMinions.stats.grow2 if score #growth_stage leMinions.temp matches 4 run return 4
$execute if block ~ ~-1 ~ $(soil) if block ~ ~ ~ $(block) run return 4
execute unless block ~ ~ ~ minecraft:air run return 0
$execute if block ~ ~-1 ~ $(soil) run return 1
# Only farmland crops may convert dirt or grass into a substrate.
execute if data entity @s data.leMinions.stats{soil:"farmland"} if block ~ ~-1 ~ #le_minions:type_3/soil run return 3
return 0
