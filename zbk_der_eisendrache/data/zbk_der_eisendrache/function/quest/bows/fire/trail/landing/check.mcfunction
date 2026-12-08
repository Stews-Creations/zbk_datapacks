$execute unless data storage zbk_der_eisendrache:map_mask cells."$(x),$(y),$(z)" run return 0
$execute positioned $(x) $(y) $(z) unless function zbk_der_eisendrache:map_mask/scan/walkable run return 0
$execute positioned $(x) $(y) $(z) run return run function zbk_der_eisendrache:quest/bows/fire/trail/landing/accept
