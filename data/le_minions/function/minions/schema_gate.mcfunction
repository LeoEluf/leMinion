# Executor: minion marker at its own position. Runs only while leMinions.schema_rev differs from #schema_rev.
# Same checks main_marker used to repeat every tick: schema migration, legacy stock, then the stock guard.
execute unless score @s leMinions.maintenance matches 0..7 run function le_minions:minions/check_player/set_phase
execute unless entity @s[tag=leMinions.removing] unless data entity @s data.leMinions{stats_schema:1,ui_schema:2,content_schema:1,release_schema:1,catalog_schema:2} run function le_minions:minions/schema_gate/migrate
execute unless data entity @s data.leMinions.stock run function le_minions:minions/storage/migrate
execute unless data entity @s data.leMinions.stock run return fail

# A partially migrated marker keeps working, as before, but is not cached.
execute unless data entity @s data.leMinions{stats_schema:1,ui_schema:2,content_schema:1,release_schema:1,catalog_schema:2} run return 1

# Mirror rarely changing flags into tags so the tick reads no marker NBT for them.
tag @s remove leMinions.export
execute if data entity @s data.leMinions{export_stock:1b} run tag @s add leMinions.export
tag @s remove leMinions.power_off
execute if data entity @s data.leMinions{power_off:1b} run tag @s add leMinions.power_off
tag @s remove leMinions.ui_ambiguous
execute if data entity @s data.leMinions.ui.input_ambiguous run tag @s add leMinions.ui_ambiguous
# Rebuild the menu once per schema revision, so new buttons (slot 6 power, rev 3) reach menus built earlier.
tag @s add leMinions.ui_dirty
execute unless data entity @s data.leMinions.ui{page:"root"} positioned ~ ~-1 ~ run function le_minions:minions/check_player/is_far

# Rev 4: bring back an armor stand displaced by the tree-wait bug (minions/recover_stand).
function le_minions:minions/recover_stand
tag @s remove leMinions.migration_pending
scoreboard players operation @s leMinions.schema_rev = #schema_rev leMinions.temp
return 1
