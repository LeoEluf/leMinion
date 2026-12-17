# Executor: minion marker. Tags with leMinions.reacher every player whose own reach covers this marker.
# Callers remove leMinions.reacher when they finish.
tag @a[tag=leMinions.reacher] remove leMinions.reacher
tag @s add leMinions.reach_target
execute as @a at @s anchored eyes positioned ^ ^ ^ run function le_minions:player/reach/test
tag @s remove leMinions.reach_target
