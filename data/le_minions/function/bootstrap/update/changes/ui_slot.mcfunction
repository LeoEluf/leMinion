# Idempotent move; source is removed only after the destination is durable.
$execute unless data entity @s data.leMinions.ui.upgrades.$(from).$(kind) run return 1
# If an interrupted run left both entries, accept only the same upgrade ID.
scoreboard players set #slot_conflict leMinions.temp 0
data modify storage le_minions:stats migration_slot set value {}
$execute if data entity @s data.leMinions.ui.upgrades.$(to) run data modify storage le_minions:stats migration_slot.id set from entity @s data.leMinions.ui.upgrades.$(from).id
$execute if data entity @s data.leMinions.ui.upgrades.$(to) store success score #slot_conflict leMinions.temp run data modify storage le_minions:stats migration_slot.id set from entity @s data.leMinions.ui.upgrades.$(to).id
execute if score #slot_conflict leMinions.temp matches 1 run return fail
$execute unless data entity @s data.leMinions.ui.upgrades.$(to) run data modify entity @s data.leMinions.ui.upgrades.$(to) set from entity @s data.leMinions.ui.upgrades.$(from)
$execute unless data entity @s data.leMinions.ui.upgrades.$(to).$(kind) run return fail
$data modify entity @s data.leMinions.ui.upgrades.$(to).slot set value $(to)
$execute if data entity @s data.leMinions.ui.upgrades.$(to).stack run data modify entity @s data.leMinions.ui.upgrades.$(to).stack.Slot set value $(to)b
$data remove entity @s data.leMinions.ui.upgrades.$(from)
return 1
