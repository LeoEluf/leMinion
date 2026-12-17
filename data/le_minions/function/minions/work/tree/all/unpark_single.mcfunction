# Executor: wood minion marker in single-side mode without a current cycle. Argument: dir (chosen side).
# Takes one parked cycle back into data.leMinions.tree, the chosen side first; it finishes where it was planted.
$execute if data entity @s data.leMinions.trees.$(dir) run return run function le_minions:minions/work/tree/all/unpark {dir:"$(dir)"}
execute if data entity @s data.leMinions.trees.north run return run function le_minions:minions/work/tree/all/unpark {dir:"north"}
execute if data entity @s data.leMinions.trees.east run return run function le_minions:minions/work/tree/all/unpark {dir:"east"}
execute if data entity @s data.leMinions.trees.south run return run function le_minions:minions/work/tree/all/unpark {dir:"south"}
execute if data entity @s data.leMinions.trees.west run return run function le_minions:minions/work/tree/all/unpark {dir:"west"}
return fail
