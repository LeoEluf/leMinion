# Executor: wood minion marker, positioned at the trunk base. Arguments: height, l1, l2, l3, log, log_test, leaves.
# Caller (tree/grow) checked in this tick that all height + 21 positions are air, so every count below should match.
# Leaves are non-persistent with the distance they would have next to the trunk, so they decay once the logs are gone.
scoreboard players set #tree_blocks leMinions.temp 0
$execute store result score #tree_part leMinions.temp run fill ~ ~ ~ ~ ~$(l2) ~ $(log) replace #le_minions:type_4/clear
scoreboard players operation #tree_blocks leMinions.temp += #tree_part leMinions.temp
# Rings: the four sides touch the trunk (distance 1), the four corners touch a side (distance 2).
$execute store result score #tree_part leMinions.temp run fill ~1 ~$(l1) ~ ~1 ~$(l2) ~ $(leaves)[persistent=false,distance=1] replace #le_minions:type_4/clear
scoreboard players operation #tree_blocks leMinions.temp += #tree_part leMinions.temp
$execute store result score #tree_part leMinions.temp run fill ~-1 ~$(l1) ~ ~-1 ~$(l2) ~ $(leaves)[persistent=false,distance=1] replace #le_minions:type_4/clear
scoreboard players operation #tree_blocks leMinions.temp += #tree_part leMinions.temp
$execute store result score #tree_part leMinions.temp run fill ~ ~$(l1) ~1 ~ ~$(l2) ~1 $(leaves)[persistent=false,distance=1] replace #le_minions:type_4/clear
scoreboard players operation #tree_blocks leMinions.temp += #tree_part leMinions.temp
$execute store result score #tree_part leMinions.temp run fill ~ ~$(l1) ~-1 ~ ~$(l2) ~-1 $(leaves)[persistent=false,distance=1] replace #le_minions:type_4/clear
scoreboard players operation #tree_blocks leMinions.temp += #tree_part leMinions.temp
$execute store result score #tree_part leMinions.temp run fill ~-1 ~$(l1) ~-1 ~1 ~$(l2) ~1 $(leaves)[persistent=false,distance=2] replace #le_minions:type_4/clear
scoreboard players operation #tree_blocks leMinions.temp += #tree_part leMinions.temp
# Top cross: center above the top log (distance 1), its four sides (distance 2).
$execute store result score #tree_part leMinions.temp run fill ~ ~$(l3) ~ ~ ~$(l3) ~ $(leaves)[persistent=false,distance=1] replace #le_minions:type_4/clear
scoreboard players operation #tree_blocks leMinions.temp += #tree_part leMinions.temp
$execute store result score #tree_part leMinions.temp run fill ~-1 ~$(l3) ~ ~1 ~$(l3) ~ $(leaves)[persistent=false,distance=2] replace #le_minions:type_4/clear
scoreboard players operation #tree_blocks leMinions.temp += #tree_part leMinions.temp
$execute store result score #tree_part leMinions.temp run fill ~ ~$(l3) ~-1 ~ ~$(l3) ~1 $(leaves)[persistent=false,distance=2] replace #le_minions:type_4/clear
scoreboard players operation #tree_blocks leMinions.temp += #tree_part leMinions.temp

$scoreboard players set #tree_expected leMinions.temp $(height)
scoreboard players add #tree_expected leMinions.temp 21
execute if score #tree_blocks leMinions.temp = #tree_expected leMinions.temp run return 1
# Incomplete structure (unexpected): undo it. These exact positions were air at the start of this call,
# so a matching block here can only be one this call placed. The top corners are not part of the tree.
$fill ~-1 ~$(l1) ~-1 ~1 ~$(l2) ~1 minecraft:air replace $(leaves)[persistent=false]
$fill ~-1 ~$(l3) ~ ~1 ~$(l3) ~ minecraft:air replace $(leaves)[persistent=false]
$fill ~ ~$(l3) ~-1 ~ ~$(l3) ~1 minecraft:air replace $(leaves)[persistent=false]
$fill ~ ~ ~ ~ ~$(l2) ~ minecraft:air replace $(log_test)
return 0
