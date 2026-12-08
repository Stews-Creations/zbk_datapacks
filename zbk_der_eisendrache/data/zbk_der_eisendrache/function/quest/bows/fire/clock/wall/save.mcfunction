execute unless loaded 158 168 -111 run return 0
execute in zbk:door_storage unless loaded 0 64 -1056 run return 0
execute unless block 158 168 -111 minecraft:cobblestone_stairs[facing=east,half=bottom,shape=straight,waterlogged=false] run return 0
execute if data block 158 167 -112 {} run return 0
execute if data block 158 167 -111 {} run return 0
execute if data block 158 167 -110 {} run return 0
execute if data block 158 168 -112 {} run return 0
execute if data block 158 168 -111 {} run return 0
execute if data block 158 168 -110 {} run return 0
execute if data block 158 169 -112 {} run return 0
execute if data block 158 169 -111 {} run return 0
execute if data block 158 169 -110 {} run return 0
scoreboard players set #de_fq_saved temp 0
execute store success score #de_fq_saved temp run clone 158 167 -112 158 169 -110 to zbk:door_storage 0 64 -1056 replace force
execute unless score #de_fq_saved temp matches 1 run return 0
data modify storage zbk_der_eisendrache:fire_quest fixed_saved set value 1b
return 1
