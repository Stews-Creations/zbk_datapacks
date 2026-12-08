execute unless score #active zbk.de matches 1 run return 0
execute unless score #gun_id stats matches 18 run return 0
execute unless score #wolf_pending stats matches 1 run return 0
function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/impact/create
function zbk:global/events/request/complete {result:1}
