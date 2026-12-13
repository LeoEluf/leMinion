# Reverse stage order prevents multiple growth stages in one action.
$execute positioned ~$(x) ~$(y) ~$(z) unless block ~ ~-1 ~ $(soil) run return 0
$execute if block ~$(x) ~$(y) ~$(z) $(grow3) run return run setblock ~$(x) ~$(y) ~$(z) $(ready)
$execute if block ~$(x) ~$(y) ~$(z) $(grow2) run return run setblock ~$(x) ~$(y) ~$(z) $(grow3)
$execute if block ~$(x) ~$(y) ~$(z) $(block) run return run setblock ~$(x) ~$(y) ~$(z) $(grow2)
return 0
