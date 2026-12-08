tag @s add de_ft_runtime
tag @s add de_ft_shard
scoreboard players operation @s de_ft_epoch = #epoch de_ft_state
scoreboard players operation @s de_fire_piece = #de_ft_piece temp
scoreboard players set @s de_fire_age 0
data merge entity @s {item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/fire/shard"}},item_display:"fixed",brightness:{block:15,sky:15},view_range:3f,shadow_radius:0f,width:5f,height:4f}
function zbk_der_eisendrache:combat/weapons/guns/fire_bow/visuals/pose
