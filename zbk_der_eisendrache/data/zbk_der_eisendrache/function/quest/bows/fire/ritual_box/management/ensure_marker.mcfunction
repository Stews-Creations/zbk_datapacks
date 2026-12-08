# Fixed Fire box placement; the existing authored box model is independent.
execute unless loaded 182 135 -101 run return 0
execute unless entity @e[type=marker,tag=de_fb_marker] run summon marker 182.375 135.375 -100.6875 {Tags:["de_fb_marker"],Rotation:[-90f,0f]}
