# Each matching player is counted once, even if several inventory views contain the icon.
tag @a[tag=leMinions.ui_claim] remove leMinions.ui_claim
$execute as @a[distance=..10] if items entity @s player.cursor *[minecraft:custom_data~{leMinions:{minion_id:$(minion_id),revision:$(revision),menu_page:"$(menu_page)",menu_slot:$(menu_slot)}}] run tag @s add leMinions.ui_claim
$execute as @a[distance=..10,tag=!leMinions.ui_claim] if items entity @s inventory.* *[minecraft:custom_data~{leMinions:{minion_id:$(minion_id),revision:$(revision),menu_page:"$(menu_page)",menu_slot:$(menu_slot)}}] run tag @s add leMinions.ui_claim
$execute as @a[distance=..10,tag=!leMinions.ui_claim] if items entity @s hotbar.* *[minecraft:custom_data~{leMinions:{minion_id:$(minion_id),revision:$(revision),menu_page:"$(menu_page)",menu_slot:$(menu_slot)}}] run tag @s add leMinions.ui_claim
execute store result score #ui_claimants leMinions.temp if entity @a[tag=leMinions.ui_claim,distance=..10]
execute if score #ui_claimants leMinions.temp matches 1 run tag @a[tag=leMinions.ui_claim,distance=..10] add this_player
tag @a[tag=leMinions.ui_claim] remove leMinions.ui_claim
