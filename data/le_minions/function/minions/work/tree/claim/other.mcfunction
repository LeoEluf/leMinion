# Executor: wood minion marker, positioned at a trunk base; #minion_id holds its ID.
# Returns 1 when another minion's claim could overlap this tree: trunks up to 2 blocks apart
# horizontally (leaf radius 1 + 1) and up to 5 blocks apart vertically. The own claim never blocks.
execute align xyz positioned ~-2 ~-5 ~-2 as @e[type=block_display,tag=leMinions.tree_claim,dx=4,dy=10,dz=4] unless score @s leMinions.id = #minion_id leMinions.temp run return 1
return 0
