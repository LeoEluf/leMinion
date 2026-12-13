$execute unless data entity @s data.leMinions.ui.upgrades.$(slot) run return 1
scoreboard players set #delivery_result leMinions.temp 0
$execute store result score #delivery_result leMinions.temp run function le_minions:minions/ui/action/upgrades/drop_stack with entity @s data.leMinions.ui.upgrades.$(slot)
execute unless score #delivery_result leMinions.temp matches 1.. run return fail
$data remove entity @s data.leMinions.ui.upgrades.$(slot)
return 1
