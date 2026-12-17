# A growing crop is usable space but has no work to enqueue.
scoreboard players set #grid_valid leMinions.temp 1
$execute if score #cell leMinions.temp matches 1 run data modify storage le_minions:stats get_grid.place append value {x:$(x),y:$(y),z:$(z)}
$execute if score #cell leMinions.temp matches 2 run data modify storage le_minions:stats get_grid.harvest append value {x:$(x),y:$(y),z:$(z)}
$execute if score #cell leMinions.temp matches 3 run data modify storage le_minions:stats get_grid.till append value {x:$(x),y:$(y),z:$(z)}
$execute if score #cell leMinions.temp matches 4 if data storage le_minions:stats get_grid.criteria.grow2 run data modify storage le_minions:stats get_grid.grow append value {x:$(x),y:$(y),z:$(z)}
