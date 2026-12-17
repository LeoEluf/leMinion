# Type 2 cell. Result: 0 unavailable, 1 place, 2 harvest. Air needs support below.
$execute if block ~ ~ ~ $(block) run return 2
execute unless block ~ ~ ~ minecraft:air run return 0
return run function le_minions:minions/work/get_grid/check_block/type_2
