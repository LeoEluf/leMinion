# Executor: minion marker, positioned at the barrel. Queue: storage le_minions:ui in.
# Each stack goes whole into an empty inventory slot of this_player (ui/give_stack). Stops at the first stack
# that does not fit; ui/return drops that stack and the rest at the player's feet.
execute unless data storage le_minions:ui in[0] run return 1
data modify storage le_minions:stats transfer_item set from storage le_minions:ui in[0]
execute unless function le_minions:minions/ui/give_stack run return run data remove storage le_minions:stats transfer_item
data remove storage le_minions:ui in[0]
return run function le_minions:minions/ui/return_inventory
