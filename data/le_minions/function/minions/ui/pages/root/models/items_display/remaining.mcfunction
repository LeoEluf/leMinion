execute unless data storage le_minions:ui stock_display.remaining[0] run return 0
data modify storage le_minions:ui stock_display.entries append from storage le_minions:ui stock_display.remaining[0]
data remove storage le_minions:ui stock_display.remaining[0]
function le_minions:minions/ui/pages/root/models/items_display/remaining
