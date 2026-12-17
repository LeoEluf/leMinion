# Executor: a sapling item from the minion's own leaves. Adds its count to #leaf_total.
execute store result score #leaf_n leMinions.temp run data get entity @s Item.count 1
scoreboard players operation #leaf_total leMinions.temp += #leaf_n leMinions.temp
