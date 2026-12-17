# The primary product comes first; wheat seeds come second when present.
data modify storage le_minions:ui stock_display set value {slots:[13,14,15],entries:[],remaining:[]}
data modify storage le_minions:ui stock_display.remaining set from entity @s data.leMinions.stock
data modify storage le_minions:ui stock_display.item set from entity @s data.leMinions.stats.item
function le_minions:minions/ui/pages/root/models/items_display/primary with storage le_minions:ui stock_display
# Keep configured secondary products and seeds in a stable order. Wood minions show their saplings second.
execute if data entity @s data.leMinions{type:"4"} if data entity @s data.leMinions.stats.sapling run data modify storage le_minions:ui stock_display.item set from entity @s data.leMinions.stats.sapling
execute if data entity @s data.leMinions{type:"4"} if data entity @s data.leMinions.stats.sapling run function le_minions:minions/ui/pages/root/models/items_display/primary with storage le_minions:ui stock_display
execute if data entity @s data.leMinions.stats.secondary_item run data modify storage le_minions:ui stock_display.item set from entity @s data.leMinions.stats.secondary_item
execute if data entity @s data.leMinions.stats.secondary_item run function le_minions:minions/ui/pages/root/models/items_display/primary with storage le_minions:ui stock_display
execute if data entity @s data.leMinions.stats.seed_item run data modify storage le_minions:ui stock_display.item set from entity @s data.leMinions.stats.seed_item
execute if data entity @s data.leMinions.stats.seed_item run function le_minions:minions/ui/pages/root/models/items_display/primary with storage le_minions:ui stock_display
execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions.stats.seed_item run data modify storage le_minions:ui stock_display.item set value "wheat_seeds"
execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions.stats.seed_item run function le_minions:minions/ui/pages/root/models/items_display/primary with storage le_minions:ui stock_display
function le_minions:minions/ui/pages/root/models/items_display/remaining
function le_minions:minions/ui/pages/root/models/items_display/loop
data remove storage le_minions:ui stock_display
