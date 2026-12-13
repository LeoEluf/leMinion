# Release marker only; all state migrations remain in the earlier schema stages.
data modify entity @s data.leMinions.dp_version set from storage le_minions:stats dp_version.version
data modify entity @s data.leMinions.release_schema set value 1
return 1
