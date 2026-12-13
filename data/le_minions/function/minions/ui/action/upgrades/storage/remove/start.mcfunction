# Refuse capacity reductions that would strand stored resources.
function le_minions:minions/stats/get_stats
$execute store result score #upgrade leMinions.temp run data get entity @s data.leMinions.ui.upgrades.$(slot).storage 1
scoreboard players operation #max_storage leMinions.temp -= #upgrade leMinions.temp
execute if score #items leMinions.temp > #max_storage leMinions.temp run tellraw @p[tag=this_player,distance=..10] {text:"Collect stored items before removing this storage upgrade.",color:"red"}
execute if score #items leMinions.temp > #max_storage leMinions.temp run return fail

scoreboard players set #delivery_result leMinions.temp 0
$execute store result score #delivery_result leMinions.temp run function le_minions:minions/ui/action/upgrades/return_upgrade {slot:"$(slot)"}
execute unless score #delivery_result leMinions.temp matches 1.. run return fail
execute store result entity @s data.leMinions.max_storage int 1 run scoreboard players get #max_storage leMinions.temp
scoreboard players reset @s leMinions.capacity
$data remove entity @s data.leMinions.ui.upgrades.$(slot)
tag @s add leMinions.ui_dirty
execute as @a[tag=this_player] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1 1
return 1
