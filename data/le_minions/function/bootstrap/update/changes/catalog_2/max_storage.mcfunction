# max_storage = 64 + the storage of each installed storage upgrade (slots 1 and 2), as storage/insert adds it.
scoreboard players set #balance_storage leMinions.temp 64
scoreboard players set #balance_part leMinions.temp 0
execute if data entity @s data.leMinions.ui.upgrades.1.storage store result score #balance_part leMinions.temp run data get entity @s data.leMinions.ui.upgrades.1.storage 1
scoreboard players operation #balance_storage leMinions.temp += #balance_part leMinions.temp
scoreboard players set #balance_part leMinions.temp 0
execute if data entity @s data.leMinions.ui.upgrades.2.storage store result score #balance_part leMinions.temp run data get entity @s data.leMinions.ui.upgrades.2.storage 1
scoreboard players operation #balance_storage leMinions.temp += #balance_part leMinions.temp
execute store result entity @s data.leMinions.max_storage int 1 run scoreboard players get #balance_storage leMinions.temp
