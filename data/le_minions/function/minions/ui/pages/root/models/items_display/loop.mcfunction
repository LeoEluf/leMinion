# pages/root/models/items_display/loop.mcfunction
execute unless data storage le_minions:ui stock_display.entries[0] run return 0
execute unless data storage le_minions:ui stock_display.slots[0] run return 0

data modify storage le_minions:ui stock_icon set from storage le_minions:ui stock_display.entries[0]
data modify storage le_minions:ui stock_icon.slot set from storage le_minions:ui stock_display.slots[0]
execute store result score #icon_count leMinions.temp run data get storage le_minions:ui stock_icon.count 1
execute if score #icon_count leMinions.temp matches 65.. run scoreboard players set #icon_count leMinions.temp 64
execute store result storage le_minions:ui stock_icon.take int 1 run scoreboard players get #icon_count leMinions.temp

function le_minions:minions/ui/pages/root/models/items_display/set_item with storage le_minions:ui stock_icon

data remove storage le_minions:ui stock_display.entries[0]
data remove storage le_minions:ui stock_display.slots[0]
function le_minions:minions/ui/pages/root/models/items_display/loop