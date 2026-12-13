$execute if block ~ ~ ~ $(block) run return run function le_minions:minions/work/get_grid/check_block/define_1
execute unless block ~ ~ ~ air run return run function le_minions:minions/work/get_grid/check_block/define_-1

$execute if data entity @s data.leMinions{type:"1"} run function le_minions:minions/work/get_grid/check_block/type_1 {row:"$(row)",y:"$(y)",col:"$(col)",block:"$(block)"}
$execute if data entity @s data.leMinions{type:"2"} run function le_minions:minions/work/get_grid/check_block/type_2 {row:"$(row)",y:"$(y)",col:"$(col)",block:"$(block)"}
