# Executor: wood minion marker; #minion_id holds its ID; storage le_minions:stats tree_args.dir is the side of the
# cycle being released or planted. With one cycle at a time (single side, nothing parked) every claim of this minion
# goes, as before. While other cycles run (all-positions mode, or parked cycles being finished) only this side's claim goes.
execute if data entity @s data.leMinions.wood{dir:"all"} run return run function le_minions:minions/work/tree/claim/release_dir with storage le_minions:stats tree_args
execute if function le_minions:minions/work/tree/parked run return run function le_minions:minions/work/tree/claim/release_dir with storage le_minions:stats tree_args
execute as @e[type=block_display,tag=leMinions.tree_claim,distance=..6] if score @s leMinions.id = #minion_id leMinions.temp run kill @s
return 1
