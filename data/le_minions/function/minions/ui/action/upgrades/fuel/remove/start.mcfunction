#sound
execute as @a[tag=this_player] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1 1

scoreboard players set #delivery_result leMinions.temp 0
$execute store result score #delivery_result leMinions.temp run function le_minions:minions/ui/action/upgrades/return_upgrade {slot:"$(slot)"}
execute unless score #delivery_result leMinions.temp matches 1.. run return fail

#update efficiency
$function le_minions:minions/ui/action/upgrades/fuel/update_efficiency {path: "entity @s data.leMinions.ui.upgrades.$(slot).efficiency", op: "-"}
function le_minions:minions/ui/action/upgrades/fuel/update_time_action

#remove
$data remove entity @s data.leMinions.ui.upgrades.$(slot)
tag @s add leMinions.ui_dirty
