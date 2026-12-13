# The collection summary at slot 24 is rendered separately.
execute unless data entity @s data.leMinions{export_stock:1b} run function le_minions:minions/ui/pages/root/models/storage_management/export_button {label:"§cChest extract: OFF",glint:false,id:"minecraft:copper_chest"}
execute if data entity @s data.leMinions{export_stock:1b} run function le_minions:minions/ui/pages/root/models/storage_management/export_button {label:"§aChest extract: ON",glint:true,id:"minecraft:oxidized_copper_chest"}
