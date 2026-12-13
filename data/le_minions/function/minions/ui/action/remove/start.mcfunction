# The button positions this action at the marker. Further ticks can finish a failed delivery.
execute positioned ~ ~-1 ~ unless function le_minions:minions/ui/return_unclaimed run return fail
playsound minecraft:block.anvil.destroy master @p[tag=this_player] ~ ~ ~ 1 1.5 1
particle minecraft:cloud ~ ~.5 ~ 0 0 0 0.05 5 normal
tag @s add leMinions.removing
tag @s remove leMinions.working
return run function le_minions:minions/ui/action/remove/finish
