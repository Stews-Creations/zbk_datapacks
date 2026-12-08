$execute as @e[type=item_display,tag=de_fq_wheel] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:[0f,0f,$(z),$(w)]}}
