# Count the 36 storage slots and free room in compatible plain stacks.
scoreboard players set #inv_occupied leMinions.temp 0
scoreboard players set #inv_partial leMinions.temp 0
data modify storage le_minions:ui inv_scan set value []
data modify storage le_minions:ui inv_scan set from entity @p[tag=this_player,distance=..10] Inventory
function le_minions:minions/ui/action/inventory_space/loop with storage le_minions:ui stock_delivery
scoreboard players set #inv_free leMinions.temp 36
scoreboard players operation #inv_free leMinions.temp -= #inv_occupied leMinions.temp
scoreboard players operation #inv_free leMinions.temp *= #64 leMinions.temp
scoreboard players operation #inv_free leMinions.temp += #inv_partial leMinions.temp
data remove storage le_minions:ui inv_scan
