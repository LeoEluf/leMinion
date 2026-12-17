# Plant existing farmland before tilling another cell so bare farmland gets used promptly.
execute if data storage le_minions:stats get_grid.place[0] run return run function le_minions:minions/work/get_work {list:"place",work:"plant"}
execute if data storage le_minions:stats get_grid.till[0] run return run function le_minions:minions/work/get_work {list:"till",work:"till"}
execute if data storage le_minions:stats get_grid.criteria.grow2 if data storage le_minions:stats get_grid.grow[0] run return run function le_minions:minions/work/get_work {list:"grow",work:"grow"}
execute if data storage le_minions:stats get_grid.harvest[0] run function le_minions:minions/work/get_work {list:"harvest",work:"harvest"}
