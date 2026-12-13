execute if score #exported leMinions.temp matches 1 run return 0
execute unless data storage le_minions:stats export_slots[0] run return 0
data modify storage le_minions:stats export_stack.slot set from storage le_minions:stats export_slots[0]
data remove storage le_minions:stats export_slots[0]
function le_minions:minions/storage/export/inspect with storage le_minions:stats export_stack
function le_minions:minions/storage/export/next
