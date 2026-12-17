# Executor: wood minion marker. Returns 1 when a cycle is parked in data.leMinions.trees (all-positions mode).
execute if data entity @s data.leMinions.trees.north run return 1
execute if data entity @s data.leMinions.trees.east run return 1
execute if data entity @s data.leMinions.trees.south run return 1
execute if data entity @s data.leMinions.trees.west run return 1
return fail
