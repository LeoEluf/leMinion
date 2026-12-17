# Executor: wood minion marker (type 4) building the root mask. Slot 23 (third row, between chest export in 22 and collect all in 24) holds
# the planting-side control; for the other types it stays the invisible filler from ui/pages/default_page. Until 2026-12-15 17:30 the control was in slot 8, which is a filler again.
data modify storage le_minions:ui tree_side set value {side:"North",icon:"minecraft:oak_sapling"}
execute if data entity @s data.leMinions.wood{dir:"east"} run data modify storage le_minions:ui tree_side.side set value "East"
execute if data entity @s data.leMinions.wood{dir:"south"} run data modify storage le_minions:ui tree_side.side set value "South"
execute if data entity @s data.leMinions.wood{dir:"west"} run data modify storage le_minions:ui tree_side.side set value "West"
execute if data entity @s data.leMinions.wood{dir:"all"} run data modify storage le_minions:ui tree_side.side set value "All positions"
execute if data entity @s data.leMinions.stats.sapling run data modify storage le_minions:ui tree_side.icon set from entity @s data.leMinions.stats.sapling
function le_minions:minions/ui/pages/root/models/tree/side_item with storage le_minions:ui tree_side

# All positions: one status line per side, then the click hint.
execute if data entity @s data.leMinions.wood{dir:"all"} run return run function le_minions:minions/ui/pages/root/models/tree/side_all
# Cycle status. A cycle on another side finishes there before the new side is used.
execute unless data entity @s data.leMinions.tree run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7Cycle: §bwaiting to plant§r'
execute if data entity @s data.leMinions.tree{state:"sapling"} run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7Cycle: §bsapling growing§r'
execute if data entity @s data.leMinions.tree{state:"tree"} run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7Cycle: §bharvesting logs§r'
data modify storage le_minions:ui tree_side.current set value ""
execute if data entity @s data.leMinions.tree.dir run data modify storage le_minions:ui tree_side.current set from entity @s data.leMinions.tree.dir
scoreboard players set #tree_side_diff leMinions.temp 0
execute if data entity @s data.leMinions.tree.dir store success score #tree_side_diff leMinions.temp run data modify storage le_minions:ui tree_side.current set from entity @s data.leMinions.wood.dir
execute if score #tree_side_diff leMinions.temp matches 1 run function le_minions:minions/ui/pages/root/models/tree/side_current with entity @s data.leMinions.tree
execute if function le_minions:minions/work/tree/parked run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7Trees from the all-positions mode finish first.§r'
function le_minions:minions/ui/pages/root/models/tree/side_end
