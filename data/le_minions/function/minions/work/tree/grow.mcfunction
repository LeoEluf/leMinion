# Executor: wood minion marker whose sapling finished its stages. Arguments: storage le_minions:stats tree_args.
# Every position is checked again in this tick before any block is placed.
# Leaves left by an earlier tree (non-persistent, distance 7) are broken with their normal drops, as in tree/plant_at.
$execute positioned ~$(x) ~ ~$(z) if loaded ~-1 ~ ~-1 if loaded ~1 ~ ~1 run fill ~-1 ~ ~-1 ~1 ~5 ~1 minecraft:air replace #minecraft:leaves[persistent=false,distance=7] destroy
scoreboard players set #tree_space leMinions.temp 0
$execute positioned ~$(x) ~ ~$(z) store result score #tree_space leMinions.temp run function le_minions:minions/work/tree/space/check with storage le_minions:stats tree_args
$execute if score #tree_space leMinions.temp matches 1 positioned ~$(x) ~ ~$(z) if function le_minions:minions/work/tree/claim/other run scoreboard players set #tree_space leMinions.temp 5
execute unless score #tree_space leMinions.temp matches 1 run return run function le_minions:minions/work/tree/blocked with storage le_minions:stats tree_args

scoreboard players set #tree_placed leMinions.temp 0
$execute positioned ~$(x) ~ ~$(z) store result score #tree_placed leMinions.temp run function le_minions:minions/work/tree/place with storage le_minions:stats tree_args
execute unless score #tree_placed leMinions.temp matches 1 run return run function le_minions:minions/work/tree/wait {code:4,text:"§cTree space blocked! :("}

# The tree exists: the claim stays as an invisible display until the cycle ends.
data modify entity @s data.leMinions.tree.state set value "tree"
function le_minions:minions/work/tree/claim/hide with storage le_minions:stats tree_args
tag @s add leMinions.ui_dirty
function le_minions:minions/work/tree/clear_wait
$return run function le_minions:minions/work/tree/feedback {sound:"tree_grow",animation:"place",x:$(x),y:$(l1),z:$(z)}
