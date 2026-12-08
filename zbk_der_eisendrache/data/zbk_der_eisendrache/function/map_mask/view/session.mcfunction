data modify storage zbk_der_eisendrache:map_mask view set value []
$data modify storage zbk_der_eisendrache:map_mask view set from storage zbk_der_eisendrache:map_mask views."$(id)"
function zbk_der_eisendrache:map_mask/view/tick
$data modify storage zbk_der_eisendrache:map_mask views."$(id)" set from storage zbk_der_eisendrache:map_mask view
