execute unless score #active zbk.de matches 1 run return 0
summon interaction ~ ~ ~ {Tags:["de_fb_runtime","de_fb_content","de_fb_interaction"],width:1f,height:1f,response:true}
$summon text_display ~ ~2.3 ~ {Tags:["de_fb_runtime","de_fb_content","de_fb_label"],billboard:"center",background:0,shadow:true,text:{text:"$(label)",color:"gold"},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.6f,0.6f,0.6f]}}
scoreboard players operation @e[tag=de_fb_content] de_fb_state = #phase de_fb_state
