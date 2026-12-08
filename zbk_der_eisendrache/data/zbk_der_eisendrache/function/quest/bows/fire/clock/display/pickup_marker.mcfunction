# Derived adapter for shared binding, recreated from the fixed layout only after reveal.
execute if entity @e[type=marker,tag=de_fq_arrow_marker] run return 0
summon marker 157.0 167.0 -110.5 {Tags:["de_fq_runtime","de_fq_arrow_marker","de_bow_pickup"],Rotation:[90f,0f],data:{quest:2,model:"fire"}}
