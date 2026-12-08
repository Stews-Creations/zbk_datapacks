$summon item_display ~0.5 ~0.5 ~0.5 {Tags:["de_fc_runtime","de_fc_$(circle)"],item_display:"fixed",item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/fire/circle_fill/seamless/$(tile)/air"}},brightness:{block:15,sky:15},view_range:3f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f]}}
execute if score #total de_fc_done matches 3.. run return 0
$summon interaction ~0.25 ~0.002 ~0.25 {Tags:["de_fc_runtime","de_fc_$(circle)","de_fc_gap","de_fc_new"],width:0.5f,height:0.5f,response:0b}
$scoreboard players set @e[tag=de_fc_new] de_fc_done $(circle)
tag @e[tag=de_fc_new] remove de_fc_new
$summon interaction ~0.25 ~0.002 ~0.75 {Tags:["de_fc_runtime","de_fc_$(circle)","de_fc_gap","de_fc_new"],width:0.5f,height:0.5f,response:0b}
$scoreboard players set @e[tag=de_fc_new] de_fc_done $(circle)
tag @e[tag=de_fc_new] remove de_fc_new
$summon interaction ~0.25 ~0.502 ~0.25 {Tags:["de_fc_runtime","de_fc_$(circle)","de_fc_gap","de_fc_new"],width:0.5f,height:0.5f,response:0b}
$scoreboard players set @e[tag=de_fc_new] de_fc_done $(circle)
tag @e[tag=de_fc_new] remove de_fc_new
$summon interaction ~0.25 ~0.502 ~0.75 {Tags:["de_fc_runtime","de_fc_$(circle)","de_fc_gap","de_fc_new"],width:0.5f,height:0.5f,response:0b}
$scoreboard players set @e[tag=de_fc_new] de_fc_done $(circle)
tag @e[tag=de_fc_new] remove de_fc_new
$summon interaction ~0.75 ~0.002 ~0.25 {Tags:["de_fc_runtime","de_fc_$(circle)","de_fc_gap","de_fc_new"],width:0.5f,height:0.5f,response:0b}
$scoreboard players set @e[tag=de_fc_new] de_fc_done $(circle)
tag @e[tag=de_fc_new] remove de_fc_new
$summon interaction ~0.75 ~0.002 ~0.75 {Tags:["de_fc_runtime","de_fc_$(circle)","de_fc_gap","de_fc_new"],width:0.5f,height:0.5f,response:0b}
$scoreboard players set @e[tag=de_fc_new] de_fc_done $(circle)
tag @e[tag=de_fc_new] remove de_fc_new
$summon interaction ~0.75 ~0.502 ~0.25 {Tags:["de_fc_runtime","de_fc_$(circle)","de_fc_gap","de_fc_new"],width:0.5f,height:0.5f,response:0b}
$scoreboard players set @e[tag=de_fc_new] de_fc_done $(circle)
tag @e[tag=de_fc_new] remove de_fc_new
$summon interaction ~0.75 ~0.502 ~0.75 {Tags:["de_fc_runtime","de_fc_$(circle)","de_fc_gap","de_fc_new"],width:0.5f,height:0.5f,response:0b}
$scoreboard players set @e[tag=de_fc_new] de_fc_done $(circle)
tag @e[tag=de_fc_new] remove de_fc_new
