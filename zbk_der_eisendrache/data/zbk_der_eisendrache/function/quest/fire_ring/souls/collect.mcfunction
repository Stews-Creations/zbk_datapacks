# Existing shared kill routing deduplicates victims and attributes native melee souls.
$execute if score #$(id) de_fs_souls matches 10.. run return 0
$scoreboard players add #$(id) de_fs_souls 1
$summon marker ~ ~0.8 ~ {Tags:["de_fs_runtime","de_fs_soul","de_fs_new"],data:{id:$(id)}}
$execute if score #$(id) de_fs_souls matches 10 as @e[tag=de_fs_new] run data modify entity @s data.final set value 1b
tag @e[tag=de_fs_new] remove de_fs_new
$execute if score #$(id) de_fs_souls matches 10 run scoreboard players set #$(id) de_fs_stage 1
$execute if score #$(id) de_fs_souls matches 10 run scoreboard players set #$(id) de_fs_timer 100
