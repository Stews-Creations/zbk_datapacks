scoreboard players set #de_fs_killer temp 0
$execute as @a[nbt={UUID:$(fire_soul_killer)}] run scoreboard players operation #de_fs_killer temp = @s id
function zbk_der_eisendrache:quest/fire_ring/souls/accept

scoreboard players operation #map_killer temp = #de_fs_killer temp
function zbk_der_eisendrache:quest/bows/fire/ritual_box/souls/accept
