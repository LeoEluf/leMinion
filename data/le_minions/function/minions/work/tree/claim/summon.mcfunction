# Executor: wood minion marker; #minion_id holds its ID. Arguments: dir, x, z, block, scale, shift (strings).
# The display is both the visible artificial sapling and the claim of the tree area. It is a block_display,
# so random ticks and randomTickSpeed never affect it. Its side tag lets claim/orphan find the owner.
$execute positioned ~$(x) ~ ~$(z) align xyz run summon minecraft:block_display ~ ~ ~ {Tags:["leMinions.tree_claim","leMinions.tree_new","leMinions.tree_$(dir)"],block_state:"$(block)",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[$(shift)f,0f,$(shift)f],scale:[$(scale)f,$(scale)f,$(scale)f]}}
scoreboard players operation @e[type=block_display,tag=leMinions.tree_new,distance=..6] leMinions.id = #minion_id leMinions.temp
tag @e[type=block_display,tag=leMinions.tree_new,distance=..6] remove leMinions.tree_new
