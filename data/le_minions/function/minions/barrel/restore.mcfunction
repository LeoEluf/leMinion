execute store success score #barrel_replaced leMinions.temp run setblock ~ ~ ~ minecraft:barrel[facing=up]
execute unless score #barrel_replaced leMinions.temp matches 1 run return fail
$data merge block ~ ~ ~ $(saved)
tag @s add leMinions.ui_dirty
return 1
