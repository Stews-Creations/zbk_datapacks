execute if score #running de_fm matches 1 run function zbk_der_eisendrache:map_mask/scan/step
execute if score #running de_fm matches 1 run function zbk_der_eisendrache:map_mask/scan/step
execute if score #running de_fm matches 1 run function zbk_der_eisendrache:map_mask/scan/step
execute if score #running de_fm matches 1 run function zbk_der_eisendrache:map_mask/scan/step
function zbk_der_eisendrache:map_mask/scan/retry
execute unless data storage zbk_der_eisendrache:map_mask queue[0] unless data storage zbk_der_eisendrache:map_mask pending[0] run function zbk_der_eisendrache:map_mask/scan/done
