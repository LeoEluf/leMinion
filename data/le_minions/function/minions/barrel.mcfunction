execute if block ~ ~-1 ~ minecraft:barrel positioned ~ ~-1 ~ run return run function le_minions:minions/barrel/reorient

# Recreate only a missing barrel. Any replacement block stays in place.
execute positioned ~ ~-1 ~ unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air unless block ~ ~ ~ minecraft:void_air run return fail
execute store success score #barrel_replaced leMinions.temp run setblock ~ ~-1 ~ minecraft:barrel[facing=up]
execute unless score #barrel_replaced leMinions.temp matches 1 run return fail
execute positioned ~ ~-.5 ~ run kill @e[distance=...5,limit=1,sort=nearest,type=item,nbt={Item:{id:"minecraft:barrel"}}]
tag @s add leMinions.ui_dirty
