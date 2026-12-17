# Executor: a player. Stores this player's reach radius, in blocks, in storage le_minions:ui reach.r.
# Radius = effective minecraft:block_interaction_range (modifiers included, read every call)
#        + 4    (vanilla keeps a container open up to the interaction range plus 4 blocks)
#        + 1.25 (the marker sits on the barrel's top face; distance is measured to the marker, not to the block box).
execute store result score @s leMinions.reach run attribute @s minecraft:block_interaction_range get 100
scoreboard players add @s leMinions.reach 525
execute store result storage le_minions:ui reach.r double 0.01 run scoreboard players get @s leMinions.reach
