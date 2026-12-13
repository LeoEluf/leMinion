data modify storage le_minions:ui in set value []
data modify storage le_minions:ui in set from block ~ ~ ~ Items
data remove storage le_minions:ui in[{components:{"minecraft:custom_data":{leMinions:{}}}}]
