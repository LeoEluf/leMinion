$execute unless data storage le_minions:stats upgrades.storage."$(id)" run return 0
# The same item as the installed one keeps the upgrade and returns the whole new stack.
scoreboard players set #same_stack leMinions.temp 0
$execute store result score #same_stack leMinions.temp run function le_minions:minions/ui/action/upgrades/same_stack {slot:"$(slot)"}
execute if score #same_stack leMinions.temp matches 1 run return run function le_minions:minions/ui/action/upgrades/same_feedback
function le_minions:minions/stats/get_stats
$execute store result score #old_upgrade leMinions.temp run data get entity @s data.leMinions.ui.upgrades.$(slot).storage 1
$execute store result score #new_upgrade leMinions.temp run data get storage le_minions:stats upgrades.storage."$(id)".storage 1
scoreboard players operation #max_storage leMinions.temp -= #old_upgrade leMinions.temp
scoreboard players operation #max_storage leMinions.temp += #new_upgrade leMinions.temp
execute if score #items leMinions.temp > #max_storage leMinions.temp run tellraw @p[tag=this_player] {text:"Collect stored items before using a smaller storage upgrade.",color:"red"}
execute if score #items leMinions.temp > #max_storage leMinions.temp run return 0
scoreboard players set #delivery_result leMinions.temp 0
$execute store result score #delivery_result leMinions.temp run function le_minions:minions/ui/action/upgrades/return_upgrade {slot:"$(slot)"}
execute unless score #delivery_result leMinions.temp matches 1.. run return fail
# Commit the old removal before installing the validated replacement.
function le_minions:minions/stats/get_stats
scoreboard players operation #max_storage leMinions.temp -= #old_upgrade leMinions.temp
execute store result entity @s data.leMinions.max_storage int 1 run scoreboard players get #max_storage leMinions.temp
$data remove entity @s data.leMinions.ui.upgrades.$(slot)
function le_minions:minions/ui/action/upgrades/storage/insert with storage le_minions:stats upgrades.item
tag @s add leMinions.ui_dirty
return 1
