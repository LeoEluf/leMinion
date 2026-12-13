function le_minions:minions/work/finish
execute if data entity @s data.leMinions.display{space:1} if data storage le_minions:stats get_grid.grid[] run return run function le_minions:minions/work/get_grid/space/reset
execute unless data entity @s data.leMinions.display{space:1} unless data storage le_minions:stats get_grid.grid[] run function le_minions:minions/work/get_grid/space/not_enough
