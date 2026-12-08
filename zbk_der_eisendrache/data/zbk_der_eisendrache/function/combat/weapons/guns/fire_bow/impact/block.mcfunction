execute unless score #active zbk.de matches 1 run return 0
execute unless score #gun_id stats matches 17 run return 0
execute unless score #fire_pending stats matches 1 run return 0
function zbk_der_eisendrache:combat/weapons/guns/fire_bow/impact/create
function zbk:global/events/request/complete {result:1}
