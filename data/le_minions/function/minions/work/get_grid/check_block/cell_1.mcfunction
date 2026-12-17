# Type 1 cell. Result: 0 unavailable, 1 place, 2 harvest.
$execute if block ~ ~ ~ $(block) run return 2
execute unless block ~ ~ ~ minecraft:air run return 0
return 1
