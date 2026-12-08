# Load every Der Eisendrache feature so its objectives and triggers always exist.
function zbk_der_eisendrache:rocket/on_load
function zbk_der_eisendrache:rocket_test_launch/on_load
function zbk_der_eisendrache:115_launch/on_load
function zbk_der_eisendrache:anti_gravity/on_load
function zbk_der_eisendrache:map_pack_a_punch/on_load
function zbk_der_eisendrache:tram/on_load
function zbk_der_eisendrache:quest/on_load
function zbk_der_eisendrache:player/voice/on_load
function zbk_der_eisendrache:game/audio/music/initialize
scoreboard objectives add character dummy

function zbk_der_eisendrache:combat/weapons/guns/fire_bow/on_load
function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/on_load
function zbk_der_eisendrache:combat/weapons/guns/void_bow/on_load

scoreboard objectives add de_bow_give trigger
scoreboard players set @a de_bow_give 0
