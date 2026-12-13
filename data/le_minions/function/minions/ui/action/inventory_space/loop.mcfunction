execute unless data storage le_minions:ui inv_scan[0] run return 0
execute store result score #inv_slot leMinions.temp run data get storage le_minions:ui inv_scan[0].Slot 1
execute if score #inv_slot leMinions.temp matches 0..35 run scoreboard players add #inv_occupied leMinions.temp 1
$execute if score #inv_slot leMinions.temp matches 0..35 unless data storage le_minions:ui inv_scan[0].components if data storage le_minions:ui inv_scan[0]{id:"$(item)"} run function le_minions:minions/ui/action/inventory_space/partial
$execute if score #inv_slot leMinions.temp matches 0..35 unless data storage le_minions:ui inv_scan[0].components if data storage le_minions:ui inv_scan[0]{id:"minecraft:$(item)"} run function le_minions:minions/ui/action/inventory_space/partial
data remove storage le_minions:ui inv_scan[0]
function le_minions:minions/ui/action/inventory_space/loop with storage le_minions:ui stock_delivery
