tag @s add de_ft_runtime
tag @s add de_ft_full_arrow
scoreboard players operation @s de_ft_epoch = #epoch de_ft_state
data merge entity @s {item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/arrows/fire"}},item_display:"fixed",brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.65f,0.65f,0.65f]}}
execute if data storage zbk_der_eisendrache:fire_trail arrow.y run function zbk_der_eisendrache:quest/bows/fire/trail/orb/arrow_position with storage zbk_der_eisendrache:fire_trail arrow
