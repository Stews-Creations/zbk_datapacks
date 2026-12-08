execute if score #gun_id stats matches 11 store result score #de_el_vane_hit stats run function zbk_der_eisendrache:events/electric_bow_vane_shot
execute if score #gun_id stats matches 11 if score #de_el_vane_hit stats matches 1 run function zbk:global/events/request/complete {result:1}
execute if score #gun_id stats matches 11 run function zbk_der_eisendrache:events/fire_bow_rock_shot
execute if score #gun_id stats matches 11 run function zbk_der_eisendrache:events/fire_bow_circle_shot
