execute unless data entity @s Items[{components:{"minecraft:custom_data":{leMinions:{}}}}] run return 0
data remove entity @s Items[{components:{"minecraft:custom_data":{leMinions:{}}}}]
# The position is still the minion's. Switch the executor back from the cart.
execute if entity @p[distance=..10] as @e[type=marker,tag=leMinions.minion,distance=..0,limit=1] positioned ~ ~-1 ~ run function le_minions:minions/ui/refresh
