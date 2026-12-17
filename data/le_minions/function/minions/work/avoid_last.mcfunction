# Macro: x and z of the last changed cell. All cells share y, so x and z identify a cell.
execute store result score #list_len leMinions.temp if data storage le_minions:stats get_grid.place[]
$execute if score #list_len leMinions.temp matches 2.. run data remove storage le_minions:stats get_grid.place[{x:$(x),z:$(z)}]
execute store result score #list_len leMinions.temp if data storage le_minions:stats get_grid.harvest[]
$execute if score #list_len leMinions.temp matches 2.. run data remove storage le_minions:stats get_grid.harvest[{x:$(x),z:$(z)}]

# A list still holding the last cell has no other target. If the other action has one, use that action;
# otherwise keep it, so a minion with a single usable cell never stalls.
$execute if data storage le_minions:stats get_grid.place[{x:$(x),z:$(z)}] if data storage le_minions:stats get_grid.harvest[0] run data modify storage le_minions:stats get_grid.place set value []
$execute if data storage le_minions:stats get_grid.harvest[{x:$(x),z:$(z)}] if data storage le_minions:stats get_grid.place[0] run data modify storage le_minions:stats get_grid.harvest set value []
