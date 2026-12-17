# Executor: wood minion marker, positioned at the trunk base (minion height). Arguments: l1, l2, l3.
# Result: 1 every tree position is free, 2 not loaded, 3 no soil below, 4 a position holds a block.
# Only air and cave_air count as free: void_air (outside the build height) and any other block stop the step.
execute unless loaded ~-1 ~ ~-1 run return 2
execute unless loaded ~1 ~ ~-1 run return 2
execute unless loaded ~-1 ~ ~1 run return 2
execute unless loaded ~1 ~ ~1 run return 2
execute unless block ~ ~-1 ~ #le_minions:type_4/soil run return 3
# Trunk: heights 0 to l2 (l1 = 2 or 3, l2 = l1 + 1).
execute unless block ~ ~ ~ #le_minions:type_4/clear run return 4
execute unless block ~ ~1 ~ #le_minions:type_4/clear run return 4
execute unless block ~ ~2 ~ #le_minions:type_4/clear run return 4
$execute unless block ~ ~$(l1) ~ #le_minions:type_4/clear run return 4
$execute unless block ~ ~$(l2) ~ #le_minions:type_4/clear run return 4
# Leaf rings at l1 and l2 (eight cells each around the trunk).
$execute positioned ~ ~$(l1) ~ unless function le_minions:minions/work/tree/space/ring run return 4
$execute positioned ~ ~$(l2) ~ unless function le_minions:minions/work/tree/space/ring run return 4
# Top cross at l3: the cell above the top log and its four sides.
$execute unless block ~ ~$(l3) ~ #le_minions:type_4/clear run return 4
$execute unless block ~1 ~$(l3) ~ #le_minions:type_4/clear run return 4
$execute unless block ~-1 ~$(l3) ~ #le_minions:type_4/clear run return 4
$execute unless block ~ ~$(l3) ~1 #le_minions:type_4/clear run return 4
$execute unless block ~ ~$(l3) ~-1 #le_minions:type_4/clear run return 4
return 1
