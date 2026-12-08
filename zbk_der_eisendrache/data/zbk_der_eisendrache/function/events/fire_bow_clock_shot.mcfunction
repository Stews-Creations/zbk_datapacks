execute unless score #active zbk.de matches 1 run return 0
execute if data storage zbk:events stack[-1].context{handled:1b} run return 0
execute store result score #de_fq_hit temp run function zbk_der_eisendrache:quest/bows/fire/clock/interactions/check_shot
execute if score #de_fq_hit temp matches 1 run function zbk:global/events/request/complete {result:1}
