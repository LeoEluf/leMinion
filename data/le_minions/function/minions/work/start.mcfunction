function le_minions:minions/work/get_grid/start
execute if score #grid_valid leMinions.temp matches 0 run return 0
execute if data entity @s data.leMinions{type:"3"} run return run function le_minions:minions/work/crop

# Fill an empty position first. When the grid is filled, harvest a matching block.
execute if data storage le_minions:stats get_grid.place[0] run return run function le_minions:minions/work/get_work {list:"place",work:"place"}
execute if data storage le_minions:stats get_grid.harvest[0] run function le_minions:minions/work/get_work {list:"harvest",work:"break"}
