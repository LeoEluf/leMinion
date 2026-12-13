execute store result score #roll_max leMinions.temp run data get entity @s data.leMinions.max_storage 1
execute store result score #stock_used leMinions.temp run data get entity @s data.leMinions.item_count 1
scoreboard players operation #roll_max leMinions.temp -= #stock_used leMinions.temp
scoreboard players operation #roll_max leMinions.temp < #seed_max leMinions.temp
execute unless score #roll_max leMinions.temp matches 1.. run return 0
data modify storage le_minions:stats reward.id set value "wheat_seeds"
execute if data entity @s data.leMinions.stats.seed_item run data modify storage le_minions:stats reward.id set from entity @s data.leMinions.stats.seed_item
execute store result storage le_minions:stats reward.max int 1 run scoreboard players get #roll_max leMinions.temp
return run function le_minions:minions/storage/roll_reward with storage le_minions:stats reward
