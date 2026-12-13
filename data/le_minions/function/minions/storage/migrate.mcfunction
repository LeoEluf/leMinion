execute if data entity @s data.leMinions.stock run return 1
data modify entity @s data.leMinions.stock set value []
scoreboard players reset @s leMinions.capacity
execute if data entity @s data.leMinions.ui{page:"root"} run tag @s add leMinions.ui_dirty
execute unless data entity @s data.leMinions.item_count run data modify entity @s data.leMinions.item_count set value 0
execute store result score #legacy_stock leMinions.temp run data get entity @s data.leMinions.item_count 1
execute unless score #legacy_stock leMinions.temp matches 1.. run return 1
execute unless data entity @s data.leMinions.stats.item run data remove entity @s data.leMinions.stock
execute unless data entity @s data.leMinions.stats.item run return fail
data modify storage le_minions:stats stock_legacy set value {}
data modify storage le_minions:stats stock_legacy.id set from entity @s data.leMinions.stats.item
data modify storage le_minions:stats stock_legacy.count set from entity @s data.leMinions.item_count
data modify entity @s data.leMinions.stock append from storage le_minions:stats stock_legacy
return 1
