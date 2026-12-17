execute as @e[tag=leMinions.minion,type=marker] at @s run function le_minions:bootstrap/update/check
# Wood minion claims whose owner is gone (for example a marker removed with /kill).
execute as @e[type=block_display,tag=leMinions.tree_claim] at @s run function le_minions:minions/work/tree/claim/orphan
