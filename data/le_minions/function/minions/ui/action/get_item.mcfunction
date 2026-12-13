execute store result score #items leMinions.temp run data get entity @s data.leMinions.item_count
$execute unless score #items leMinions.temp matches $(count).. run return 0

#sound
execute as @p[tag=this_player] at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 100 2 1

#give item
$execute store success score #delivered leMinions.temp run give @p[tag=this_player] $(item) $(count)
execute unless score #delivered leMinions.temp matches 1 run return 0

#remove score
$scoreboard players remove #items leMinions.temp $(count)
execute store result entity @s data.leMinions.item_count int 1 run scoreboard players get #items leMinions.temp

scoreboard players reset @s leMinions.capacity
