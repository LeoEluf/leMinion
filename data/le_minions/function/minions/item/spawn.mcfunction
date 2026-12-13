$function le_minions:minions/item/create {spawn_egg: "$(spawn_egg)", "type":"$(type)", "material": "$(material)", "time_action": "$(time_action)"}

summon item ~ ~ ~ {Item:{id:"minecraft:knowledge_book",count:1b,components:{"minecraft:custom_data":{spawn_item:1b}}},PickupDelay:40}

data remove storage le_minions:stats transfer_item
execute in minecraft:overworld run data modify storage le_minions:stats transfer_item set from block 99999 -64 99999 Items[0]
data modify entity @e[type=item,distance=..1,nbt={Item:{components:{"minecraft:custom_data":{spawn_item:1b}}}},sort=nearest,limit=1] Item set from storage le_minions:stats transfer_item
data remove storage le_minions:stats transfer_item
execute in minecraft:overworld run data remove block 99999 -64 99999 Items

kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:knowledge_book",components:{"minecraft:custom_data":{spawn_item:1b}}}}]
