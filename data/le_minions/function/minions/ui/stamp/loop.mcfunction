execute unless data storage le_minions:ui stamp_queue[0] run return 0
data modify storage le_minions:ui stamp_item set from storage le_minions:ui stamp_queue[0]
data remove storage le_minions:ui stamp_queue[0]
execute store result storage le_minions:ui stamp_context.menu_slot int 1 run data get storage le_minions:ui stamp_item.Slot
data modify storage le_minions:ui stamp_item.components."minecraft:custom_data".leMinions merge from storage le_minions:ui stamp_context
data modify storage le_minions:ui current append from storage le_minions:ui stamp_item
function le_minions:minions/ui/stamp/loop
