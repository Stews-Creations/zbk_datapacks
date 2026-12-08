tag @s add de_fire_runtime
tag @s add de_fire_shard
scoreboard players operation @s de_fire_id = #next de_fire_id
scoreboard players operation @s de_fire_piece = #fire_piece stats
scoreboard players set @s de_fire_age 0
data merge entity @s {item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/fire/shard"}},item_display:"fixed",brightness:{block:15,sky:15},view_range:2f,shadow_radius:0f,width:5f,height:4f}
function zbk_der_eisendrache:combat/weapons/guns/fire_bow/visuals/pose
