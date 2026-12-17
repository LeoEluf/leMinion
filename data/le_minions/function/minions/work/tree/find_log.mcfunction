# Executor: wood minion marker, positioned at the trunk base. #tree_next and tree_args.next hold the height to test.
$execute if block ~ ~$(next) ~ $(log_test) run return 1
scoreboard players remove #tree_next leMinions.temp 1
execute if score #tree_next leMinions.temp matches ..-1 run return 0
execute store result storage le_minions:stats tree_args.next int 1 run scoreboard players get #tree_next leMinions.temp
return run function le_minions:minions/work/tree/find_log with storage le_minions:stats tree_args
