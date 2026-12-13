execute unless data entity @s data.leMinions.ui{mask_schema:2b} run tag @s add leMinions.ui_dirty
# Snapshot the block entity once; the other comparisons use storage.
execute if entity @s[tag=leMinions.new_minion] run return 0
execute if data entity @s data.leMinions.ui.input_ambiguous positioned ~ ~-1 ~ run return run function le_minions:minions/check_player/changed

data modify storage le_minions:ui current set value []
data modify storage le_minions:ui current set from block ~ ~-1 ~ Items
data modify storage le_minions:ui compared set value []
data modify storage le_minions:ui compared set from entity @s data.leMinions.ui.previous
execute store success score #bool leMinions.temp run data modify storage le_minions:ui compared set from storage le_minions:ui current
execute if score #bool leMinions.temp matches 1 positioned ~ ~-1 ~ run function le_minions:minions/check_player/changed
