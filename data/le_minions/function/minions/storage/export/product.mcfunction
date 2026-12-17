# One stock product per call (storage le_minions:stats export_queue[0]); stops after the first exported stack.
execute unless data storage le_minions:stats export_queue[0] run return 0
data modify storage le_minions:stats export_stack set from storage le_minions:stats export_queue[0]
data remove storage le_minions:stats export_queue[0]
execute store result score #export_limit leMinions.temp run data get storage le_minions:stats export_stack.count 1
execute if score #export_limit leMinions.temp matches 65.. run scoreboard players set #export_limit leMinions.temp 64
data modify storage le_minions:stats export_slots set value [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26]
scoreboard players set #export_empty leMinions.temp -1
function le_minions:minions/storage/export/next
execute if score #exported leMinions.temp matches 0 if score #export_empty leMinions.temp matches 0.. run function le_minions:minions/storage/export/empty
execute if score #exported leMinions.temp matches 1 run return 1
return run function le_minions:minions/storage/export/product
