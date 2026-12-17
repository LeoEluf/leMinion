# Cell result: 0 unavailable, 1 place/plant, 2 harvest, 3 till, 4 growing.
# Fallback for a type without its own cell check (types 1, 2 and 3 use cell_1, cell_2 and type_3).
$execute if block ~ ~ ~ $(block) run return 2
return 0
