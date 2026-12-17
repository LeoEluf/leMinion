# Executor: minion marker. Returns an installed upgrade to this_player: first an empty inventory slot,
# otherwise dropped at the player's feet. Returns 1 only after one of the two is confirmed.
$function le_minions:minions/ui/action/upgrades/stack_item with entity @s data.leMinions.ui.upgrades.$(slot)
execute if function le_minions:minions/ui/give_stack run return 1
execute at @p[tag=this_player] run return run function le_minions:minions/item/drop
