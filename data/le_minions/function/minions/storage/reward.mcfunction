execute store result score #roll_max leMinions.temp run data get entity @s data.leMinions.max_storage 1
execute store result score #stock_used leMinions.temp run data get entity @s data.leMinions.item_count 1
scoreboard players operation #roll_max leMinions.temp -= #stock_used leMinions.temp
# Seed producing crops reserve one slot so a small harvest still fits.
scoreboard players set #seed_max leMinions.temp 0
execute if data entity @s data.leMinions.stats.seed_max unless data entity @s data.leMinions{ignore_seeds:1b} if data entity @s data.leMinions.stats.seed_item store result score #seed_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions{ignore_seeds:1b} unless data entity @s data.leMinions.stats.seed_item if data entity @s data.leMinions.stats.seed_max store result score #seed_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
execute if score #seed_max leMinions.temp matches 1.. run scoreboard players remove #roll_max leMinions.temp 1
execute store result score #configured_yield leMinions.temp run data get entity @s data.leMinions.stats.count 1
scoreboard players operation #roll_max leMinions.temp < #configured_yield leMinions.temp
execute unless score #roll_max leMinions.temp matches 1.. run return fail
data modify storage le_minions:stats reward set value {}
data modify storage le_minions:stats reward.id set from entity @s data.leMinions.stats.item
execute store result storage le_minions:stats reward.max int 1 run scoreboard players get #roll_max leMinions.temp
scoreboard players set #reward_applied leMinions.temp 0
execute store result score #reward_applied leMinions.temp run function le_minions:minions/storage/roll_reward with storage le_minions:stats reward
execute unless score #reward_applied leMinions.temp matches 1 run return fail
scoreboard players set #seed_applied leMinions.temp 1
execute if score #seed_max leMinions.temp matches 1.. store result score #seed_applied leMinions.temp run function le_minions:minions/storage/reward/seed
execute unless score #seed_applied leMinions.temp matches 1 run return fail
execute if data entity @s data.leMinions.stats.secondary_item run function le_minions:minions/storage/reward/secondary
return 1
