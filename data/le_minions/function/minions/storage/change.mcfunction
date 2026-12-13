$scoreboard players set #stock_delta leMinions.temp $(delta)
execute if score #stock_delta leMinions.temp matches 0 run return 0

scoreboard players set #stock_entry leMinions.temp 0
scoreboard players set #stock_total leMinions.temp 0
$execute if data entity @s data.leMinions.stock[{id:"$(id)"}] store result score #stock_entry leMinions.temp run data get entity @s data.leMinions.stock[{id:"$(id)"}].count 1
execute if data entity @s data.leMinions.item_count store result score #stock_total leMinions.temp run data get entity @s data.leMinions.item_count 1

scoreboard players operation #stock_entry leMinions.temp += #stock_delta leMinions.temp
scoreboard players operation #stock_total leMinions.temp += #stock_delta leMinions.temp
execute if score #stock_entry leMinions.temp matches ..-1 run return fail
execute if score #stock_total leMinions.temp matches ..-1 run return fail

$execute if score #stock_entry leMinions.temp matches 1.. unless data entity @s data.leMinions.stock[{id:"$(id)"}] run data modify entity @s data.leMinions.stock append value {id:"$(id)",count:0}
$execute if score #stock_entry leMinions.temp matches 1.. store result entity @s data.leMinions.stock[{id:"$(id)"}].count int 1 run scoreboard players get #stock_entry leMinions.temp
$execute if score #stock_entry leMinions.temp matches 0 run data remove entity @s data.leMinions.stock[{id:"$(id)"}]

execute store result entity @s data.leMinions.item_count int 1 run scoreboard players get #stock_total leMinions.temp
scoreboard players reset @s leMinions.capacity
execute if data entity @s data.leMinions.ui{page:"root"} run tag @s add leMinions.ui_dirty
return 1