# Positioned at the trunk center of one leaf ring. Returns 1 when the eight cells around it are free.
execute unless block ~1 ~ ~ #le_minions:type_4/clear run return 0
execute unless block ~-1 ~ ~ #le_minions:type_4/clear run return 0
execute unless block ~ ~ ~1 #le_minions:type_4/clear run return 0
execute unless block ~ ~ ~-1 #le_minions:type_4/clear run return 0
execute unless block ~1 ~ ~1 #le_minions:type_4/clear run return 0
execute unless block ~1 ~ ~-1 #le_minions:type_4/clear run return 0
execute unless block ~-1 ~ ~1 #le_minions:type_4/clear run return 0
execute unless block ~-1 ~ ~-1 #le_minions:type_4/clear run return 0
return 1
