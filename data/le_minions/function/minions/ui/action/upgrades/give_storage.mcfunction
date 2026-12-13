# Older shulker upgrades may lack the original color.
$execute if data entity @s data.leMinions.ui.upgrades.$(slot).shulker_box_id run return run function le_minions:minions/ui/action/upgrades/give_shulker with entity @s data.leMinions.ui.upgrades.$(slot)
$return run function le_minions:minions/ui/action/upgrades/give with entity @s data.leMinions.ui.upgrades.$(slot)
