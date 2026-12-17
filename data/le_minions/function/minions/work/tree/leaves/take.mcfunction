# Executor: a sapling item from the minion's own leaves. Removes up to #leaf_total units, which the stock already received.
execute store result score #leaf_n leMinions.temp run data get entity @s Item.count 1
scoreboard players operation #leaf_take leMinions.temp = #leaf_n leMinions.temp
scoreboard players operation #leaf_take leMinions.temp < #leaf_total leMinions.temp
scoreboard players operation #leaf_total leMinions.temp -= #leaf_take leMinions.temp
scoreboard players operation #leaf_n leMinions.temp -= #leaf_take leMinions.temp
execute if score #leaf_n leMinions.temp matches ..0 run return run kill @s
execute store result entity @s Item.count int 1 run scoreboard players get #leaf_n leMinions.temp
