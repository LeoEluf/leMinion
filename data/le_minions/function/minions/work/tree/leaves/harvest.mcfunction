# Executor: wood minion marker, positioned at the trunk base right after its bottom log was cut (work/tree/cut).
# Arguments: tree_args (l1, l2, l3, leaves, sapling). Harvests the 21 leaf cells this cycle placed, and only cells that
# still hold this cycle's leaf block, non-persistent (player-placed leaves are persistent and never touched).
# Each cell is looted as if broken by hand (no tool, so no shears or Silk Touch drop) and its drops appear at one
# collection point: the center of the trunk base, 1/16 above its floor, a point no other drop shares in this tick.
# Then the cells become air without a second drop. leaves/collect credits the saplings and leaves the rest on the ground.
tag @e[type=item,tag=leMinions.leaf_drop] remove leMinions.leaf_drop
$execute if block ~1 ~$(l1) ~ $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~1 ~$(l1) ~
$execute if block ~-1 ~$(l1) ~ $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~-1 ~$(l1) ~
$execute if block ~ ~$(l1) ~1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~ ~$(l1) ~1
$execute if block ~ ~$(l1) ~-1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~ ~$(l1) ~-1
$execute if block ~1 ~$(l1) ~1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~1 ~$(l1) ~1
$execute if block ~1 ~$(l1) ~-1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~1 ~$(l1) ~-1
$execute if block ~-1 ~$(l1) ~1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~-1 ~$(l1) ~1
$execute if block ~-1 ~$(l1) ~-1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~-1 ~$(l1) ~-1
$execute if block ~1 ~$(l2) ~ $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~1 ~$(l2) ~
$execute if block ~-1 ~$(l2) ~ $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~-1 ~$(l2) ~
$execute if block ~ ~$(l2) ~1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~ ~$(l2) ~1
$execute if block ~ ~$(l2) ~-1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~ ~$(l2) ~-1
$execute if block ~1 ~$(l2) ~1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~1 ~$(l2) ~1
$execute if block ~1 ~$(l2) ~-1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~1 ~$(l2) ~-1
$execute if block ~-1 ~$(l2) ~1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~-1 ~$(l2) ~1
$execute if block ~-1 ~$(l2) ~-1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~-1 ~$(l2) ~-1
$execute if block ~ ~$(l3) ~ $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~ ~$(l3) ~
$execute if block ~1 ~$(l3) ~ $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~1 ~$(l3) ~
$execute if block ~-1 ~$(l3) ~ $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~-1 ~$(l3) ~
$execute if block ~ ~$(l3) ~1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~ ~$(l3) ~1
$execute if block ~ ~$(l3) ~-1 $(leaves)[persistent=false] run loot spawn ~ ~0.0625 ~ mine ~ ~$(l3) ~-1
$fill ~-1 ~$(l1) ~-1 ~1 ~$(l2) ~1 minecraft:air replace $(leaves)[persistent=false]
$fill ~-1 ~$(l3) ~ ~1 ~$(l3) ~ minecraft:air replace $(leaves)[persistent=false]
$fill ~ ~$(l3) ~-1 ~ ~$(l3) ~1 minecraft:air replace $(leaves)[persistent=false]
execute positioned ~ ~0.0625 ~ run tag @e[type=item,distance=..0.001] add leMinions.leaf_drop
execute if entity @e[type=item,tag=leMinions.leaf_drop,limit=1] run function le_minions:minions/work/tree/leaves/collect with storage le_minions:stats tree_args
tag @e[type=item,tag=leMinions.leaf_drop] remove leMinions.leaf_drop
return 1
