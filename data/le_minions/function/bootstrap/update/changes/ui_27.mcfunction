# Older storage slots 10/11 must move before fuel takes those indices.
scoreboard players set #slot_moved leMinions.temp 0
execute store result score #slot_moved leMinions.temp run function le_minions:bootstrap/update/changes/ui_slot {from:"10",to:"1",kind:"storage"}
execute unless score #slot_moved leMinions.temp matches 1 run return fail
scoreboard players set #slot_moved leMinions.temp 0
execute store result score #slot_moved leMinions.temp run function le_minions:bootstrap/update/changes/ui_slot {from:"11",to:"2",kind:"storage"}
execute unless score #slot_moved leMinions.temp matches 1 run return fail
scoreboard players set #slot_moved leMinions.temp 0
execute store result score #slot_moved leMinions.temp run function le_minions:bootstrap/update/changes/ui_slot {from:"13",to:"10",kind:"efficiency"}
execute unless score #slot_moved leMinions.temp matches 1 run return fail
scoreboard players set #slot_moved leMinions.temp 0
execute store result score #slot_moved leMinions.temp run function le_minions:bootstrap/update/changes/ui_slot {from:"14",to:"11",kind:"efficiency"}
execute unless score #slot_moved leMinions.temp matches 1 run return fail
execute unless function le_minions:bootstrap/update/changes/time_action run return fail
# Preserve all live stacks before changing the mask. Refresh refuses to overwrite real inputs.
function le_minions:minions/ui/pages/root/open
data modify entity @s data.leMinions.ui_schema set value 2
tag @s add leMinions.ui_dirty
data modify entity @s data.leMinions.dp_version set from storage le_minions:stats dp_version.version
data remove storage le_minions:stats migration_slot
return 1
