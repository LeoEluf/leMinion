execute unless data storage le_minions:stats transfer_item.id run return fail
execute unless data storage le_minions:stats transfer_item.count run return fail

# Spawn with the complete stack so the game never creates an empty item entity.
data modify storage le_minions:stats drop_args set value {}
data modify storage le_minions:stats drop_args.stack set from storage le_minions:stats transfer_item
data remove storage le_minions:stats drop_args.stack.Slot
return run function le_minions:minions/item/apply_drop with storage le_minions:stats drop_args
