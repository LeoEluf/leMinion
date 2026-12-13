# A nearby hopper only invalidates the menu if it moved a menu item.
execute unless data block ~ ~ ~ Items[{components:{"minecraft:custom_data":{leMinions:{}}}}] run return 0
data remove block ~ ~ ~ Items[{components:{"minecraft:custom_data":{leMinions:{}}}}]
execute if entity @p[distance=..10] at @s positioned ~ ~-1 ~ run function le_minions:minions/ui/refresh
