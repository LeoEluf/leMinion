# Executor: minion marker, positioned at the barrel. Places storage le_minions:ui in[0] on the cursor
# of the player tagged this_player. Returns 1 only when the stack is confirmed on the cursor; the caller
# then drops it from the queue. Any failure leaves the queue untouched for the item-drop flow.
#
# Guards:
# - The barrel must be open (barrel[open=true]). An item put on the cursor while no container menu is
#   open would sit on the player's inventory menu instead of under the mouse.
# - The cursor must be empty or hold only a menu icon (custom_data.leMinions). Every free menu slot
#   holds an invisible filler icon, so a left or right click that deposits a stack swaps that icon onto
#   the cursor; in practice this is the usual case. Icons are not real items (tick deletes escaped ones),
#   so replacing one loses nothing. A real item on the cursor is never replaced: the stack goes to an
#   empty inventory slot (ui/return_inventory) or, without one, the item-drop flow.
# - @a[tag=this_player,limit=1] in the Overworld copy: @p would only search the executing dimension.
# - The stack is copied through the technical shulker box, which keeps its count and components
#   (the barrel slot may differ from the queue after an upgrade was taken from it).
execute unless block ~ ~ ~ minecraft:barrel[open=true] run return fail
execute unless entity @p[tag=this_player] run return fail
execute if items entity @p[tag=this_player] player.cursor * unless items entity @p[tag=this_player] player.cursor *[minecraft:custom_data~{leMinions:{}}] run return fail
execute in minecraft:overworld unless block 99999 -64 99999 minecraft:yellow_shulker_box run return fail

data modify storage le_minions:stats transfer_item set from storage le_minions:ui in[0]
data modify storage le_minions:stats transfer_item.Slot set value 0b
execute in minecraft:overworld run data modify block 99999 -64 99999 Items set value []
execute in minecraft:overworld run data modify block 99999 -64 99999 Items append from storage le_minions:stats transfer_item
scoreboard players set #cursor_set leMinions.temp 0
execute in minecraft:overworld if items block 99999 -64 99999 container.0 * store success score #cursor_set leMinions.temp run item replace entity @a[tag=this_player,limit=1] player.cursor from block 99999 -64 99999 container.0
execute in minecraft:overworld run data modify block 99999 -64 99999 Items set value []
data remove storage le_minions:stats transfer_item
execute unless score #cursor_set leMinions.temp matches 1 run return fail
execute unless items entity @p[tag=this_player] player.cursor * run return fail
execute if items entity @p[tag=this_player] player.cursor *[minecraft:custom_data~{leMinions:{}}] run return fail
return 1
