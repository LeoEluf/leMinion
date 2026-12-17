# Executor: wood minion marker whose grown sapling cannot become a tree (#tree_space holds the reason).
# If the player chose another side meanwhile, the artificial sapling is dropped (no block exists yet)
# and the minion tries the new side in this same action. Otherwise it waits on the same spot.
# All positions: the sapling stays and waits; the next action tries the other sides first.
execute if data entity @s data.leMinions.wood{dir:"all"} run return run function le_minions:minions/work/tree/space/wait
$execute unless data entity @s data.leMinions.wood{dir:"$(dir)"} run return run function le_minions:minions/work/tree/move
return run function le_minions:minions/work/tree/space/wait
