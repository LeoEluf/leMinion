# Executor: wood minion marker with a cycle; #minion_id holds its ID. Arguments: tree_args (dir, x, z, state,
# block, scale, shift). Restores the claim display if it disappeared (for example /kill), so the area stays reserved.
scoreboard players set #tree_claims leMinions.temp 0
$execute positioned ~$(x) ~ ~$(z) align xyz as @e[type=block_display,tag=leMinions.tree_claim,distance=..0.1] if score @s leMinions.id = #minion_id leMinions.temp run scoreboard players add #tree_claims leMinions.temp 1
execute if score #tree_claims leMinions.temp matches 1.. run return 1
execute if data storage le_minions:stats tree_args{state:"tree"} run data modify storage le_minions:stats tree_args.block set value "minecraft:air"
execute if data storage le_minions:stats tree_args{state:"tree"} run data modify storage le_minions:stats tree_args merge value {scale:"1",shift:"0"}
function le_minions:minions/work/tree/claim/summon with storage le_minions:stats tree_args
return 1
