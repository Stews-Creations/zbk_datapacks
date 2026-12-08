execute as @a[scores={de_bow_give=1..}] at @s run function zbk_der_eisendrache:combat/weapons/guns/bow/dialog/give
function zbk_der_eisendrache:combat/weapons/guns/void_bow/on_tick
function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/on_tick
# Recover transient Fire effects before the active-provider guard; other map work stays guarded.
function zbk_der_eisendrache:combat/weapons/guns/fire_bow/on_tick
execute unless score #active zbk.de matches 1 run return 0
function zbk_der_eisendrache:rocket/on_tick
function zbk_der_eisendrache:rocket_test_launch/on_tick
function zbk_der_eisendrache:anti_gravity/on_tick
function zbk_der_eisendrache:115_launch/on_tick
function zbk_der_eisendrache:map_pack_a_punch/on_tick
function zbk_der_eisendrache:tram/on_tick
function zbk_der_eisendrache:quest/on_tick
function zbk_der_eisendrache:events/powerup_fuse_cleanup
function zbk_der_eisendrache:map_mask/on_tick
