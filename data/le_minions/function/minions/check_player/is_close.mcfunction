# Missing mask_schema is handled once by minions/schema_gate; the dirty tag persists until a refresh succeeds.
execute if entity @s[tag=leMinions.new_minion] run return 0
execute if entity @s[tag=leMinions.ui_ambiguous] positioned ~ ~-1 ~ run return run function le_minions:minions/check_player/changed

# Snapshot the block entity once; the other comparisons use storage.
data modify storage le_minions:ui current set value []
data modify storage le_minions:ui current set from block ~ ~-1 ~ Items
data modify storage le_minions:ui compared set value []
data modify storage le_minions:ui compared set from entity @s data.leMinions.ui.previous
execute store success score #bool leMinions.temp run data modify storage le_minions:ui compared set from storage le_minions:ui current
execute if score #bool leMinions.temp matches 1 positioned ~ ~-1 ~ run function le_minions:minions/check_player/changed
