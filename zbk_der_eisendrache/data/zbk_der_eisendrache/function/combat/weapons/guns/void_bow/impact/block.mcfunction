execute unless score #active zbk.de matches 1 run return 0
execute unless score #gun_id stats matches 19 run return 0
execute unless score #void_pending stats matches 1 run return 0
execute positioned ^ ^ ^-0.6 run function zbk_der_eisendrache:combat/weapons/guns/void_bow/impact/create
function zbk:global/events/request/complete {result:1}
