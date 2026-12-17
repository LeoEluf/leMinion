$execute unless data storage le_minions:stats upgrades.fuel."$(id)" run return 0
# The same item as the installed one keeps the upgrade and returns the whole new stack.
scoreboard players set #same_stack leMinions.temp 0
$execute store result score #same_stack leMinions.temp run function le_minions:minions/ui/action/upgrades/same_stack {slot:"$(slot)"}
execute if score #same_stack leMinions.temp matches 1 run return run function le_minions:minions/ui/action/upgrades/same_feedback
execute store result score #new_efficiency leMinions.temp run data get entity @s data.leMinions.efficiency 1
$execute store result score #old_efficiency leMinions.temp run data get entity @s data.leMinions.ui.upgrades.$(slot).efficiency 1
$execute store result score #added_efficiency leMinions.temp run data get storage le_minions:stats upgrades.fuel."$(id)".efficiency 1
scoreboard players operation #new_efficiency leMinions.temp -= #old_efficiency leMinions.temp
scoreboard players operation #new_efficiency leMinions.temp += #added_efficiency leMinions.temp
execute unless score #new_efficiency leMinions.temp matches 0..80 run return 0
scoreboard players set #delivery_result leMinions.temp 0
$execute store result score #delivery_result leMinions.temp run function le_minions:minions/ui/action/upgrades/return_upgrade {slot:"$(slot)"}
execute unless score #delivery_result leMinions.temp matches 1.. run return fail
# Existing bonus is removed before reusing the normal insertion path.
scoreboard players operation #new_efficiency leMinions.temp -= #added_efficiency leMinions.temp
execute store result entity @s data.leMinions.efficiency int 1 run scoreboard players get #new_efficiency leMinions.temp
$data remove entity @s data.leMinions.ui.upgrades.$(slot)
function le_minions:minions/ui/action/upgrades/fuel/insert with storage le_minions:stats upgrades.item
tag @s add leMinions.ui_dirty
return 1
