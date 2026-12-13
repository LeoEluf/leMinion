scoreboard players set #block_count leMinions.temp 1
scoreboard players set #seed_capacity_max leMinions.temp 0
execute if data entity @s data.leMinions.stats.seed_max unless data entity @s data.leMinions{ignore_seeds:1b} if data entity @s data.leMinions.stats.seed_item store result score #seed_capacity_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions{ignore_seeds:1b} unless data entity @s data.leMinions.stats.seed_item if data entity @s data.leMinions.stats.seed_max store result score #seed_capacity_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
execute if score #seed_capacity_max leMinions.temp matches 1.. run scoreboard players add #block_count leMinions.temp 1
scoreboard players operation #max_storage_work leMinions.temp = #max_storage leMinions.temp
scoreboard players operation #max_storage_work leMinions.temp -= #block_count leMinions.temp
