data modify storage le_minions:ui barrel_repair set value {}
data modify storage le_minions:ui barrel_repair.saved set from block ~ ~ ~
execute unless data storage le_minions:ui barrel_repair.saved run return fail
return run function le_minions:minions/barrel/restore with storage le_minions:ui barrel_repair
