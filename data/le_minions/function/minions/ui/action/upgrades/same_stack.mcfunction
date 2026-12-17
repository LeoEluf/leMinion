# Executor: minion marker, positioned at the barrel. Argument: slot.
# Returns 1 when the stack placed in that slot is the same item as the installed upgrade: same id and same
# components (name, enchantments, custom data...). Count and Slot are ignored. A legacy upgrade without a
# saved stack is compared as a plain item with that id (a renamed copy counts as different).
data remove storage le_minions:ui same_cmp
scoreboard players set #same_diff leMinions.temp 0
$data modify storage le_minions:ui same_cmp.new set from block ~ ~ ~ Items[{Slot:$(slot)b}]
$execute if data entity @s data.leMinions.ui.upgrades.$(slot).stack run data modify storage le_minions:ui same_cmp.old set from entity @s data.leMinions.ui.upgrades.$(slot).stack
$execute unless data entity @s data.leMinions.ui.upgrades.$(slot).stack run data modify storage le_minions:ui same_cmp.old.id set from entity @s data.leMinions.ui.upgrades.$(slot).id
$execute unless data entity @s data.leMinions.ui.upgrades.$(slot).stack if data entity @s data.leMinions.ui.upgrades.$(slot).shulker_box_id run data modify storage le_minions:ui same_cmp.old.id set from entity @s data.leMinions.ui.upgrades.$(slot).shulker_box_id
data remove storage le_minions:ui same_cmp.new.Slot
data remove storage le_minions:ui same_cmp.new.count
data remove storage le_minions:ui same_cmp.old.Slot
data remove storage le_minions:ui same_cmp.old.count
execute unless data storage le_minions:ui same_cmp.new.id run scoreboard players set #same_diff leMinions.temp -1
execute unless data storage le_minions:ui same_cmp.old.id run scoreboard players set #same_diff leMinions.temp -1
# A copy that changes nothing fails, so success 0 means both entries are identical.
execute if score #same_diff leMinions.temp matches -1 run return run function le_minions:minions/ui/action/upgrades/same_none
scoreboard players set #same_diff leMinions.temp 1
execute store success score #same_diff leMinions.temp run data modify storage le_minions:ui same_cmp.old set from storage le_minions:ui same_cmp.new
data remove storage le_minions:ui same_cmp
execute if score #same_diff leMinions.temp matches 0 run return 1
return fail
