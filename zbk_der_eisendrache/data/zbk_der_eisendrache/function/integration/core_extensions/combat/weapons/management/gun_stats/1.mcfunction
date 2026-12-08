data modify storage zbk:weapons guns.bow set value {id:11, pap_name:"The Krauss Refibrillator", damage:37, max_ammo:75, max_reserve:0, reload_ticks:40, is_piercing:0, spread_radius:0, trail_spacing:10, is_explosive:1, explosive_damage:37, explosive_radius:3}
data modify storage zbk:weapons guns.bow_charged set value {id:11, pap_name:"The Krauss Refibrillator", damage:40, max_ammo:75, max_reserve:0, reload_ticks:40, is_piercing:0, spread_radius:0, trail_spacing:10, is_explosive:1, explosive_damage:40, explosive_radius:4}
data modify storage zbk:weapons guns.electric_bow set value {id:12, pap_name:"The Volt", damage:45, max_ammo:75, max_reserve:0, reload_ticks:45, is_piercing:1, spread_radius:0, trail_spacing:5, is_explosive:0, explosive_damage:0, explosive_radius:0}
data modify storage zbk:weapons guns.fire_bow set from storage zbk:weapons guns.bow
data modify storage zbk:weapons guns.fire_bow.id set value 17
data modify storage zbk:weapons guns.fire_bow.pap_name set value "Fire Bow"
# Fire impact is owned by its burn/prison handler, without generic direct/splash damage.
data modify storage zbk:weapons guns.fire_bow.damage set value 0
data modify storage zbk:weapons guns.fire_bow.is_explosive set value 0
data modify storage zbk:weapons guns.fire_bow.explosive_damage set value 0
data modify storage zbk:weapons guns.wolf_bow set from storage zbk:weapons guns.bow
data modify storage zbk:weapons guns.wolf_bow.id set value 18
data modify storage zbk:weapons guns.wolf_bow.pap_name set value "Wolf Bow"
data modify storage zbk:weapons guns.void_bow set from storage zbk:weapons guns.bow
data modify storage zbk:weapons guns.void_bow.id set value 19
data modify storage zbk:weapons guns.void_bow.pap_name set value "Void Bow"
# Wolf owns its damage through the pre-impact hooks.
data modify storage zbk:weapons guns.wolf_bow.damage set value 0
data modify storage zbk:weapons guns.wolf_bow.is_explosive set value 0
data modify storage zbk:weapons guns.wolf_bow.explosive_damage set value 0
# Void owns its damage through the pre-impact hooks.
data modify storage zbk:weapons guns.void_bow.damage set value 0
data modify storage zbk:weapons guns.void_bow.is_explosive set value 0
data modify storage zbk:weapons guns.void_bow.explosive_damage set value 0
data modify storage zbk:weapons guns.wolf_bow_charged set from storage zbk:weapons guns.wolf_bow
data modify storage zbk:weapons guns.wolf_bow_charged.is_piercing set value 1
