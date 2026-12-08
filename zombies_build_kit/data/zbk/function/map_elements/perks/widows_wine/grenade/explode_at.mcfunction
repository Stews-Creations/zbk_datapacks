# Relative coordinates avoid block-center snapping when a macro expands an integer.
$execute positioned 0.0 0.0 0.0 positioned ~$(x) ~$(y) ~$(z) run function zbk:combat/weapons/grenade/effects/explode
