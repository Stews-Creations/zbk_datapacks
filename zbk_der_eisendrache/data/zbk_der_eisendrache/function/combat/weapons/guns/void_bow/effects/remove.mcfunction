scoreboard players operation #void_link stats = @s de_void_id
execute as @e[tag=de_void_held,distance=0..] if score @s de_void_id = #void_link stats run function zbk_der_eisendrache:combat/weapons/guns/void_bow/target/release
kill @s
