$data modify storage zbk_der_eisendrache:map_mask seen."$(x),$(y),$(z)" set value 2b
$data modify storage zbk_der_eisendrache:map_mask pending append value {x:$(x),y:$(y),z:$(z),d:$(d)}
