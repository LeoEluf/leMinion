# Type 3 cell. Result: 0 unavailable, 1 plant, 2 harvest, 3 till, 4 growing.
# Arguments come from storage le_minions:stats get_grid.criteria (the marker's stats), copied once per scan.
$execute if block ~ ~-1 ~ $(soil) if block ~ ~ ~ $(ready) run return 2
execute if data storage le_minions:stats get_grid.criteria.grow2 store result score #growth_stage leMinions.temp run function le_minions:minions/work/get_grid/check_block/growth with storage le_minions:stats get_grid.criteria
execute if data storage le_minions:stats get_grid.criteria.grow2 if score #growth_stage leMinions.temp matches 4 run return 4
$execute if block ~ ~-1 ~ $(soil) if block ~ ~ ~ $(block) run return 4
execute unless block ~ ~ ~ minecraft:air run return 0
$execute if block ~ ~-1 ~ $(soil) run return 1
# Only farmland crops may convert dirt or grass into a substrate.
execute if data storage le_minions:stats get_grid.criteria{soil:"farmland"} if block ~ ~-1 ~ #le_minions:type_3/soil run return 3
return 0
