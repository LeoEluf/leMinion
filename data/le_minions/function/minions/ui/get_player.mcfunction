# Executor: minion marker, positioned at the barrel. Candidates are the players whose own
# block_interaction_range reaches this barrel (player/reach/tag_reachers); the icon then binds the click.
# Each matching player is counted once, even if several inventory views contain the icon.
function le_minions:player/reach/tag_reachers
tag @a[tag=leMinions.ui_claim] remove leMinions.ui_claim
$execute as @a[tag=leMinions.reacher] if items entity @s player.cursor *[minecraft:custom_data~{leMinions:{minion_id:$(minion_id),revision:$(revision),menu_page:"$(menu_page)",menu_slot:$(menu_slot)}}] run tag @s add leMinions.ui_claim
$execute as @a[tag=leMinions.reacher,tag=!leMinions.ui_claim] if items entity @s inventory.* *[minecraft:custom_data~{leMinions:{minion_id:$(minion_id),revision:$(revision),menu_page:"$(menu_page)",menu_slot:$(menu_slot)}}] run tag @s add leMinions.ui_claim
$execute as @a[tag=leMinions.reacher,tag=!leMinions.ui_claim] if items entity @s hotbar.* *[minecraft:custom_data~{leMinions:{minion_id:$(minion_id),revision:$(revision),menu_page:"$(menu_page)",menu_slot:$(menu_slot)}}] run tag @s add leMinions.ui_claim
execute store result score #ui_claimants leMinions.temp if entity @a[tag=leMinions.ui_claim]
execute if score #ui_claimants leMinions.temp matches 1 run tag @a[tag=leMinions.ui_claim] add this_player
tag @a[tag=leMinions.ui_claim] remove leMinions.ui_claim
tag @a[tag=leMinions.reacher] remove leMinions.reacher
