function le_minions:minions/work/get_grid/start
execute unless data storage le_minions:stats get_grid.grid[] run return 0

# Fill an empty position first. When the grid is filled, harvest a matching block.
function le_minions:minions/work/get_work {filter_block:"1",fail_cmd:'function le_minions:minions/work/get_work {filter_block:"0",fail_cmd:"return 0",type:"break"}',type:"place"}
