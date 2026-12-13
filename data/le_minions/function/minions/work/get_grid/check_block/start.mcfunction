# Only consider positions in loaded chunks.
$execute positioned ~$(row) ~$(y) ~$(col) unless loaded ~ ~ ~ run return 0
$data modify storage le_minions:stats get_grid.temp set value {x:$(row),y:$(y),z:$(col),block:-1}

$execute positioned ~$(row) ~$(y) ~$(col) run function le_minions:minions/work/get_grid/check_block/check {row:"$(row)",y:"$(y)",col:"$(col)",block:"$(block)"}
execute unless data storage le_minions:stats get_grid.temp{block:-1} run data modify storage le_minions:stats get_grid.grid append from storage le_minions:stats get_grid.temp
