# Argument: slot (an empty player slot found by ui/give_stack). Copies transfer_item through the technical shulker box,
# which keeps count and components, then confirms that the slot is filled before reporting success.
data modify storage le_minions:stats give_stack set from storage le_minions:stats transfer_item
data modify storage le_minions:stats give_stack.Slot set value 0b
execute in minecraft:overworld run data modify block 99999 -64 99999 Items set value []
execute in minecraft:overworld run data modify block 99999 -64 99999 Items append from storage le_minions:stats give_stack
data remove storage le_minions:stats give_stack
scoreboard players set #give_set leMinions.temp 0
$execute in minecraft:overworld if items block 99999 -64 99999 container.0 * store success score #give_set leMinions.temp run item replace entity @a[tag=this_player,limit=1] $(slot) from block 99999 -64 99999 container.0
execute in minecraft:overworld run data modify block 99999 -64 99999 Items set value []
execute unless score #give_set leMinions.temp matches 1 run return fail
$execute unless items entity @a[tag=this_player,limit=1] $(slot) * run return fail
data remove storage le_minions:stats transfer_item
return 1
