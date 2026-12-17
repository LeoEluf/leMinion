# Scan fixed offsets in row order and skip the center occupied by the minion.

# X = -2
scoreboard players set #cell leMinions.temp 0
$execute positioned ~-2 ~$(y) ~-2 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:-2,y:$(y),z:-2}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~-2 ~$(y) ~-1 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:-2,y:$(y),z:-1}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~-2 ~$(y) ~0 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:-2,y:$(y),z:0}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~-2 ~$(y) ~1 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:-2,y:$(y),z:1}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~-2 ~$(y) ~2 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:-2,y:$(y),z:2}

# X = -1
scoreboard players set #cell leMinions.temp 0
$execute positioned ~-1 ~$(y) ~-2 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:-1,y:$(y),z:-2}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~-1 ~$(y) ~-1 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:-1,y:$(y),z:-1}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~-1 ~$(y) ~0 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:-1,y:$(y),z:0}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~-1 ~$(y) ~1 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:-1,y:$(y),z:1}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~-1 ~$(y) ~2 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:-1,y:$(y),z:2}

# X = 0
scoreboard players set #cell leMinions.temp 0
$execute positioned ~0 ~$(y) ~-2 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:0,y:$(y),z:-2}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~0 ~$(y) ~-1 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:0,y:$(y),z:-1}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~0 ~$(y) ~1 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:0,y:$(y),z:1}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~0 ~$(y) ~2 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:0,y:$(y),z:2}

# X = 1
scoreboard players set #cell leMinions.temp 0
$execute positioned ~1 ~$(y) ~-2 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:1,y:$(y),z:-2}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~1 ~$(y) ~-1 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:1,y:$(y),z:-1}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~1 ~$(y) ~0 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:1,y:$(y),z:0}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~1 ~$(y) ~1 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:1,y:$(y),z:1}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~1 ~$(y) ~2 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:1,y:$(y),z:2}

# X = 2
scoreboard players set #cell leMinions.temp 0
$execute positioned ~2 ~$(y) ~-2 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:2,y:$(y),z:-2}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~2 ~$(y) ~-1 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:2,y:$(y),z:-1}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~2 ~$(y) ~0 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:2,y:$(y),z:0}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~2 ~$(y) ~1 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:2,y:$(y),z:1}
scoreboard players set #cell leMinions.temp 0
$execute positioned ~2 ~$(y) ~2 if loaded ~ ~ ~ store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
$execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record {x:2,y:$(y),z:2}
