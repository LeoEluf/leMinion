$execute store success score #exported leMinions.temp run item replace block ~ ~ ~ container.$(slot) with $(id) $(count)
execute if score #exported leMinions.temp matches 1 run function le_minions:minions/storage/change with storage le_minions:stats export_stack
