execute unless entity @p[tag=this_player] run return fail
$execute if data entity @s data.leMinions.ui.upgrades.$(slot).stack run return run function le_minions:minions/ui/action/upgrades/return_stack {slot:"$(slot)"}
$return run function le_minions:minions/ui/action/upgrades/give_storage with entity @s data.leMinions.ui.upgrades.$(slot)
