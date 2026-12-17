# Executor: a tree claim display at its block corner (bootstrap/update/start, on load or /reload).
# Its side tag gives the direction of the owner's marker: 2 blocks away (cycles planted since 2026-12-15 17:30) or
# 3 blocks away (older cycles, which finish where they were recorded). Both places are checked.
# The claim is removed only when every checked place is loaded (execute if loaded also requires its entities to be
# loaded) and no marker with the same ID is at either of them.
scoreboard players operation #claim_id leMinions.temp = @s leMinions.id
scoreboard players set #claim_found leMinions.temp 0
scoreboard players set #claim_unknown leMinions.temp 0
execute if entity @s[tag=leMinions.tree_north] positioned ~0.5 ~ ~2.5 run function le_minions:minions/work/tree/claim/owner
execute if entity @s[tag=leMinions.tree_north] positioned ~0.5 ~ ~3.5 run function le_minions:minions/work/tree/claim/owner
execute if entity @s[tag=leMinions.tree_east] positioned ~-1.5 ~ ~0.5 run function le_minions:minions/work/tree/claim/owner
execute if entity @s[tag=leMinions.tree_east] positioned ~-2.5 ~ ~0.5 run function le_minions:minions/work/tree/claim/owner
execute if entity @s[tag=leMinions.tree_south] positioned ~0.5 ~ ~-1.5 run function le_minions:minions/work/tree/claim/owner
execute if entity @s[tag=leMinions.tree_south] positioned ~0.5 ~ ~-2.5 run function le_minions:minions/work/tree/claim/owner
execute if entity @s[tag=leMinions.tree_west] positioned ~2.5 ~ ~0.5 run function le_minions:minions/work/tree/claim/owner
execute if entity @s[tag=leMinions.tree_west] positioned ~3.5 ~ ~0.5 run function le_minions:minions/work/tree/claim/owner
execute if score #claim_found leMinions.temp matches 0 if score #claim_unknown leMinions.temp matches 0 run kill @s
