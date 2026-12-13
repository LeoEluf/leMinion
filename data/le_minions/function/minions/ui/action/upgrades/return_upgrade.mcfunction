execute unless entity @p[tag=this_player,distance=..10] run return fail
$execute if data entity @s data.leMinions.ui.upgrades.$(slot).stack at @p[tag=this_player,distance=..10] run return run function le_minions:minions/ui/action/upgrades/drop_stack with entity @s data.leMinions.ui.upgrades.$(slot)
$return run function le_minions:minions/ui/action/upgrades/give_storage with entity @s data.leMinions.ui.upgrades.$(slot)
