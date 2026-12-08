# Search a small approach-side fan; each column still stops at solid obstructions.
# Prefer the original column. Never expand beyond 1.75 blocks from the impact.
execute positioned ^0 ^ ^-0.75 if function zbk_der_eisendrache:quest/bows/fire/trail/landing/slide run return 1
execute positioned ^0 ^ ^-1.25 if function zbk_der_eisendrache:quest/bows/fire/trail/landing/slide run return 1
execute positioned ^0 ^ ^-1.75 if function zbk_der_eisendrache:quest/bows/fire/trail/landing/slide run return 1
execute positioned ^0.5 ^ ^-0.75 if function zbk_der_eisendrache:quest/bows/fire/trail/landing/slide run return 1
execute positioned ^-0.5 ^ ^-0.75 if function zbk_der_eisendrache:quest/bows/fire/trail/landing/slide run return 1
execute positioned ^0.5 ^ ^-1.25 if function zbk_der_eisendrache:quest/bows/fire/trail/landing/slide run return 1
execute positioned ^-0.5 ^ ^-1.25 if function zbk_der_eisendrache:quest/bows/fire/trail/landing/slide run return 1
return 0
