execute if score #count de_fm matches 12000.. run return run function zbk_der_eisendrache:map_mask/scan/limit
execute if score #tested de_fm matches 60000.. run return run function zbk_der_eisendrache:map_mask/scan/limit
execute unless data storage zbk_der_eisendrache:map_mask queue[0] run return 0
data modify storage zbk_der_eisendrache:map_mask node set from storage zbk_der_eisendrache:map_mask queue[0]
data remove storage zbk_der_eisendrache:map_mask queue[0]
function zbk_der_eisendrache:map_mask/scan/expand with storage zbk_der_eisendrache:map_mask node
