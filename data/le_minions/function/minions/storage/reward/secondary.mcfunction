# A prismarine crystal is awarded on one of four successful harvests, if room remains.
execute store result score #free_after leMinions.temp run data get entity @s data.leMinions.max_storage 1
execute store result score #stock_used leMinions.temp run data get entity @s data.leMinions.item_count 1
scoreboard players operation #free_after leMinions.temp -= #stock_used leMinions.temp
execute unless score #free_after leMinions.temp matches 1.. run return 0
execute store result score #secondary_chance leMinions.temp run data get entity @s data.leMinions.stats.secondary_chance 1
execute unless score #secondary_chance leMinions.temp matches 2.. run return 0
data modify storage le_minions:stats secondary_reward set value {delta:1}
data modify storage le_minions:stats secondary_reward.id set from entity @s data.leMinions.stats.secondary_item
execute store result storage le_minions:stats secondary_reward.chance int 1 run scoreboard players get #secondary_chance leMinions.temp
function le_minions:minions/storage/reward/secondary_roll with storage le_minions:stats secondary_reward
