# Clear a departing stage immediately; the maintenance hook catches runtime from later-loaded chunks.
# Display reconstruction precedes interactions, which precede animation and orb movement.

execute unless score #active zbk.de matches 1 run return 0
execute unless score #orb_state de_ft_state matches 5 unless score #active de_fb_state matches 0 run function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/clear_runtime
execute unless score #orb_state de_ft_state matches 5 run return 0
function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/ensure_marker
scoreboard players set #active de_fb_state 1
execute as @e[tag=de_fb_content] unless score @s de_fb_state = #phase de_fb_state run kill @s
execute as @e[type=marker,tag=de_fb_marker] at @s rotated as @s run function zbk_der_eisendrache:quest/bows/fire/ritual_box/display/sync
execute as @e[type=interaction,tag=de_fb_interaction] at @s if data entity @s interaction.player run function zbk_der_eisendrache:quest/bows/fire/ritual_box/interactions/read
execute as @e[type=marker,tag=de_fb_marker] at @s run function zbk_der_eisendrache:quest/bows/fire/ritual_box/animations/tick
execute as @e[type=marker,tag=de_fb_orb] at @s run function zbk_der_eisendrache:quest/bows/fire/ritual_box/animations/orb
execute if score #phase de_fb_state matches 1 at @e[type=marker,tag=de_fb_marker,limit=1] as @e[type=zombified_piglin,distance=..8] run function zbk_der_eisendrache:quest/fire_ring/souls/prepare_native
