# Return unclaimed items at the barrel, keeping their components and counts.
execute positioned ~ ~1 ~ summon minecraft:item run data modify entity @s Item set from storage le_minions:ui in[0]
data remove storage le_minions:ui in[0]
execute if data storage le_minions:ui in[0] run function le_minions:minions/ui/drop_input
