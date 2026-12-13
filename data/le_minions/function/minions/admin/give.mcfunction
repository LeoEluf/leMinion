# Run as a player: /function le_minions:minions/admin/give {type:"1",material:"dirt"}
execute unless score #transfer_ready leMinions.temp matches 1 run return fail
$execute unless data storage le_minions:stats $(type).$(material).spawn_egg run return fail
$data modify storage le_minions:stats admin_give set from storage le_minions:stats $(type).$(material)
$data modify storage le_minions:stats admin_give.type set value "$(type)"
$data modify storage le_minions:stats admin_give.material set value "$(material)"
return run function le_minions:minions/item/give with storage le_minions:stats admin_give
