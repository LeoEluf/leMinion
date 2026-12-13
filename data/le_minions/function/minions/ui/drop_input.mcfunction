execute unless data storage le_minions:ui in[0] run return 1
data modify storage le_minions:stats transfer_item set from storage le_minions:ui in[0]
scoreboard players set #input_dropped leMinions.temp 0
execute store result score #input_dropped leMinions.temp run function le_minions:minions/item/drop
execute unless score #input_dropped leMinions.temp matches 1.. run return fail
data remove storage le_minions:ui in[0]
return run function le_minions:minions/ui/drop_input
