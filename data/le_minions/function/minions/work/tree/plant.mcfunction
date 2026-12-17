# Executor: wood minion marker without a cycle. Chooses the point from tree_args.want (the selected side, or the side
# being tried by the all-positions mode).
# Offsets are relative to the marker: the trunk stands 2 blocks away at the minion height; its soil is at barrel height.
# Cycles planted before 2026-12-15 17:30 recorded x/z = ±3 and finish there; only new cycles use 2 (no block is moved).
data modify storage le_minions:stats tree_args merge value {dir:"north",x:0,z:-2}
execute if data storage le_minions:stats tree_args{want:"east"} run data modify storage le_minions:stats tree_args merge value {dir:"east",x:2,z:0}
execute if data storage le_minions:stats tree_args{want:"south"} run data modify storage le_minions:stats tree_args merge value {dir:"south",x:0,z:2}
execute if data storage le_minions:stats tree_args{want:"west"} run data modify storage le_minions:stats tree_args merge value {dir:"west",x:-2,z:0}

# Species with several leaf blocks (poplar) draw one per cycle; it is recorded with the cycle by plant_at.
execute if data entity @s data.leMinions.stats.leaves_pick[0] run function le_minions:minions/work/tree/pick_leaves

# The trunk height is drawn once per cycle and recorded; the structure functions support 4 or 5 logs.
data modify storage le_minions:stats tree_args.height_min set from entity @s data.leMinions.stats.height_min
data modify storage le_minions:stats tree_args.height_max set from entity @s data.leMinions.stats.height_max
scoreboard players set #tree_height leMinions.temp 0
execute store result score #tree_height leMinions.temp run function le_minions:minions/work/tree/roll_height with storage le_minions:stats tree_args
execute unless score #tree_height leMinions.temp matches 4..5 run scoreboard players set #tree_height leMinions.temp 4
execute store result storage le_minions:stats tree_args.height int 1 run scoreboard players get #tree_height leMinions.temp
# Leaf rings at height-2 and height-1, the top cross at height; the top log is at height-1.
scoreboard players remove #tree_height leMinions.temp 2
execute store result storage le_minions:stats tree_args.l1 int 1 run scoreboard players get #tree_height leMinions.temp
scoreboard players add #tree_height leMinions.temp 1
execute store result storage le_minions:stats tree_args.l2 int 1 run scoreboard players get #tree_height leMinions.temp
scoreboard players add #tree_height leMinions.temp 1
execute store result storage le_minions:stats tree_args.l3 int 1 run scoreboard players get #tree_height leMinions.temp
return run function le_minions:minions/work/tree/plant_at with storage le_minions:stats tree_args
