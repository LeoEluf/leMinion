execute in minecraft:overworld unless block 99999 -64 99999 minecraft:yellow_shulker_box run return fail
$function le_minions:minions/item/create {spawn_egg: "$(spawn_egg)", type: "$(type)", material: "$(material)", time_action: "$(time_action)"}
data remove storage le_minions:stats transfer_item
execute in minecraft:overworld run data modify storage le_minions:stats transfer_item set from block 99999 -64 99999 Items[0]
execute in minecraft:overworld run data remove block 99999 -64 99999 Items
return run function le_minions:minions/item/drop
