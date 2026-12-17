# Drops an installed upgrade as an item at the current position (minion removal, and the fallback of return_stack).
$function le_minions:minions/ui/action/upgrades/stack_item with entity @s data.leMinions.ui.upgrades.$(slot)
return run function le_minions:minions/item/drop
