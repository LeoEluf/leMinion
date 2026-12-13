$execute if data entity @s data.leMinions.stock[{id:"$(item)"}] run data modify storage le_minions:ui stock_display.entries append from entity @s data.leMinions.stock[{id:"$(item)"}]
$data remove storage le_minions:ui stock_display.remaining[{id:"$(item)"}]
