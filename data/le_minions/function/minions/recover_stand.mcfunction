# Executor: minion marker at its own position (minions/schema_gate, once per #schema_rev change; also safe to call by hand).
# Before 2026-12-15 19:50, a tree minion waiting because another minion's claim covered its spot ran animation/idle
# positioned at the tree spot, which teleported its armor stand 2 (or 3, for old cycles) blocks away. From there the
# usual searches (distance ..2 from the marker) could no longer find it, so it stayed displaced.
# This brings back only the armor stand with this marker's own ID, from up to 4 blocks away. It touches no block,
# no other minion's entity, and does nothing when the stand is already at the marker or cannot be found.
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
scoreboard players set #stand_home leMinions.temp 0
execute as @e[type=armor_stand,tag=leMinions.minion_as,distance=..0.5] if score @s leMinions.id = #minion_id leMinions.temp run scoreboard players set #stand_home leMinions.temp 1
execute if score #stand_home leMinions.temp matches 1 run return 0
scoreboard players set #stand_moved leMinions.temp 0
execute as @e[type=armor_stand,tag=leMinions.minion_as,distance=0.5..4] if score @s leMinions.id = #minion_id leMinions.temp store success score #stand_moved leMinions.temp run tp @s ~ ~ ~
execute unless score #stand_moved leMinions.temp matches 1 run return 0
# Pose: standing, or sitting again if the minion is paused (full storage, waiting tree step, turned off).
function le_minions:minions/animation/reset
execute if data entity @s data.leMinions.display.storage_full run function le_minions:minions/animation/idle
execute if data entity @s data.leMinions.display.tree_wait run function le_minions:minions/animation/idle
execute if entity @s[tag=leMinions.power_off] run function le_minions:minions/animation/idle
return 1
