execute unless score #active zbk.de matches 1 run return 0
execute unless score #gun_id stats matches 18 run return 0
execute unless score #wolf_pending stats matches 1 run return 0
tag @s add raycast_hit
execute if score #wolf_charged stats matches 0 as @a if score @s id = #player stats run scoreboard players set @s raycast_distance 10001
execute at @s run function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/impact/create
# Wolf owns the full impact, including immunity; never add generic bow splash.
function zbk:global/events/request/complete {result:1}
