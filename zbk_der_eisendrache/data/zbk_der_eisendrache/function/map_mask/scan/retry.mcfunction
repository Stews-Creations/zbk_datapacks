execute unless data storage zbk_der_eisendrache:map_mask pending[0] run return 0
data modify storage zbk_der_eisendrache:map_mask retry set from storage zbk_der_eisendrache:map_mask pending[0]
data remove storage zbk_der_eisendrache:map_mask pending[0]
function zbk_der_eisendrache:map_mask/scan/retry_node with storage zbk_der_eisendrache:map_mask retry
