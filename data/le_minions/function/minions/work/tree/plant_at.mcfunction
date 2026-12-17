# Executor: wood minion marker without a cycle. Arguments: storage le_minions:stats tree_args (written by tree/plant).
# A claim this minion left behind (no cycle recorded) is released before testing the point. With other cycles still
# running (all-positions mode or parked cycles) only the claim of this side is released.
function le_minions:minions/work/tree/claim/release_own

# Leaves that already lost their tree (non-persistent, distance 7) would decay by themselves; break them now with their
# normal drops so the spot frees in one action instead of minutes of random ticks. Player-placed leaves are persistent
# and leaves still attached to a tree have a smaller distance: neither is touched.
$execute positioned ~$(x) ~ ~$(z) if loaded ~-1 ~ ~-1 if loaded ~1 ~ ~1 run fill ~-1 ~ ~-1 ~1 ~5 ~1 minecraft:air replace #minecraft:leaves[persistent=false,distance=7] destroy

scoreboard players set #tree_space leMinions.temp 0
$execute positioned ~$(x) ~ ~$(z) store result score #tree_space leMinions.temp run function le_minions:minions/work/tree/space/check with storage le_minions:stats tree_args
execute unless score #tree_space leMinions.temp matches 1 run return run function le_minions:minions/work/tree/space/wait
# First claimant keeps the area; a minion never takes a claim that exists.
# Only the test runs at the tree spot; the wait runs back at the marker. Running wait positioned here made
# animation/idle teleport the armor stand to the spot (bug fixed 2026-12-15 19:50).
scoreboard players set #tree_other leMinions.temp 0
$execute positioned ~$(x) ~ ~$(z) if function le_minions:minions/work/tree/claim/other run scoreboard players set #tree_other leMinions.temp 1
execute if score #tree_other leMinions.temp matches 1 run return run function le_minions:minions/work/tree/wait {code:5,text:"§eAnother minion uses this tree spot"}

# Claim and record in this same call, so no other minion can claim the area in between.
data modify storage le_minions:stats tree_args.block set from storage le_minions:stats tree_args.sapling
data modify storage le_minions:stats tree_args merge value {scale:"0.6",shift:"0.2"}
function le_minions:minions/work/tree/claim/summon with storage le_minions:stats tree_args
$data modify entity @s data.leMinions.tree set value {state:"sapling",dir:"$(dir)",x:$(x),z:$(z),height:$(height),l1:$(l1),l2:$(l2),l3:$(l3),next:$(l2),stage:0,leaves:"$(leaves)"}
tag @s add leMinions.ui_dirty
function le_minions:minions/work/tree/clear_wait
$return run function le_minions:minions/work/tree/feedback {sound:"tree_plant",animation:"place",x:$(x),y:0,z:$(z)}
