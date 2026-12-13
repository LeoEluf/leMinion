# Keep a valid existing base interval. In its absence, use the crafting recipe's base from the catalog.
$execute unless data storage le_minions:stats $(type).$(material).time_action run return fail
scoreboard players set #base_time leMinions.temp 0
execute if data entity @s data.leMinions.stats.time_action store result score #base_time leMinions.temp run data get entity @s data.leMinions.stats.time_action 1
$execute unless score #base_time leMinions.temp matches 1.. store result score #base_time leMinions.temp run data get storage le_minions:stats $(type).$(material).time_action 1
execute unless score #base_time leMinions.temp matches 1.. run return fail

$data modify entity @s data.leMinions.stats set from storage le_minions:stats $(type).$(material)
$data modify entity @s data.leMinions.stats.layout set from storage le_minions:stats $(type).layout
$execute if data storage le_minions:stats $(type).$(material).layout run data modify entity @s data.leMinions.stats.layout set from storage le_minions:stats $(type).$(material).layout
execute store result entity @s data.leMinions.stats.time_action int 1 run scoreboard players get #base_time leMinions.temp
scoreboard players reset @s leMinions.capacity
return 1
