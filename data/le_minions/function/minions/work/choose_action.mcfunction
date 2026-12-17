# Executor: minion marker of type 1 or 2. Lists come from get_grid in this same tick.
# Rule:
# - Skip the last changed cell (data.leMinions.last_work, copied to get_grid.last) when another cell
#   offers the same action; an action whose only target is that cell yields to the other action.
# - Place and break both possible: 60% place, 40% break. One possible: do it. None: nothing to do here
#   (get_grid already shows "Not enough space" when the grid has no usable cell).
execute if data storage le_minions:stats get_grid.last run function le_minions:minions/work/avoid_last with storage le_minions:stats get_grid.last

execute unless data storage le_minions:stats get_grid.place[0] if data storage le_minions:stats get_grid.harvest[0] run return run function le_minions:minions/work/get_work {list:"harvest",work:"break"}
execute unless data storage le_minions:stats get_grid.harvest[0] if data storage le_minions:stats get_grid.place[0] run return run function le_minions:minions/work/get_work {list:"place",work:"place"}
execute unless data storage le_minions:stats get_grid.place[0] run return 0

execute store result score #work_roll leMinions.temp run random value 1..100
execute if score #work_roll leMinions.temp matches ..60 run return run function le_minions:minions/work/get_work {list:"place",work:"place"}
return run function le_minions:minions/work/get_work {list:"harvest",work:"break"}
