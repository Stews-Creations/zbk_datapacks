# Opt-in read-only power snapshots around the normal Fire trail test.
execute unless entity @s[type=player] run return 0
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
data modify storage zbk_der_eisendrache:power_trace samples set value []
function zbk_der_eisendrache:quest/bows/fire/trail/debug/snapshot {phase:"before_test"}
function zbk_der_eisendrache:quest/bows/fire/trail/management/test
function zbk_der_eisendrache:quest/bows/fire/trail/debug/snapshot {phase:"after_test"}
schedule function zbk_der_eisendrache:quest/bows/fire/trail/debug/after_1 1t replace
schedule function zbk_der_eisendrache:quest/bows/fire/trail/debug/after_20 20t replace
schedule function zbk_der_eisendrache:quest/bows/fire/trail/debug/after_100 100t replace
