function le_minions:minions/work/finish
execute if data entity @s data.leMinions.display{space:1} if score #grid_valid leMinions.temp matches 1 run return run function le_minions:minions/work/get_grid/space/reset
execute unless data entity @s data.leMinions.display{space:1} if score #grid_valid leMinions.temp matches 0 run function le_minions:minions/work/get_grid/space/not_enough
