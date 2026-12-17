# Wood minions (type 4) use one planting point chosen in the menu instead of the 5 × 5 grid.
execute if data entity @s data.leMinions{type:"4"} run return run function le_minions:minions/work/tree/start
function le_minions:minions/work/get_grid/start
execute if score #grid_valid leMinions.temp matches 0 run return 0
execute if data storage le_minions:stats get_grid{type:"3"} run return run function le_minions:minions/work/crop

# Types 1 and 2 place and break. choose_action draws between them only when both have a target.
function le_minions:minions/work/choose_action
