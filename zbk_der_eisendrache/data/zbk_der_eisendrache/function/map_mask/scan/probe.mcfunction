$execute if data storage zbk_der_eisendrache:map_mask seen."$(x),$(y),$(z)" run return 0
$execute unless loaded $(x) $(y) $(z) run return run function zbk_der_eisendrache:map_mask/scan/defer {x:$(x),y:$(y),z:$(z),d:$(d)}
$data modify storage zbk_der_eisendrache:map_mask seen."$(x),$(y),$(z)" set value 1b
scoreboard players add #tested de_fm 1
$execute positioned $(x) $(y) $(z) unless function zbk_der_eisendrache:map_mask/scan/walkable run return 0
$function zbk_der_eisendrache:map_mask/scan/accept {x:$(x),y:$(y),z:$(z),d:$(d)}
