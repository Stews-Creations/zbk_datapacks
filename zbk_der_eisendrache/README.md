# Der Eisendrache

This Minecraft Java 26.3 map add-on (datapack format 121.0) depends on ZBK base pack compatibility revision 30000 and the matching Der Eisendrache resource pack. It uses the base pack's rounds, Build Kit, and Panzer enemy.

## What it adds

- Rocket and intro sequences, rocket tests, anti-gravity movement, trams and rewards, and the fuse drop.
- Map Pack-a-Punch presentation, dragon heads, bows and their quest branches, the fire ring, wolf paintings, disco, and the quest inventory board.
- Persistent Build Kit markers for map systems, with runtime displays and interactions rebuilt after load and reset.
- Der Eisendrache sound cues, character voices, models, and other map-specific presentation.

The base pack owns the Panzer controller and its `animated_java:de_panzer` rig. This add-on keeps only map-specific quest reactions. Sound handlers live in their owning gameplay modules under `audio/`; shared character cooldowns live in `player/voice/`, and ambient music lives in `game/audio/music/`.

## Resource item IDs

Map item IDs use the `zbk_der_eisendrache:` namespace. Fuse items live under `powerups/`, Pack-a-Punch parts and signs under `map_elements/pack_a_punch/`, tram displays under `props/tram/`, and the rocket under `props/rocket/`. Bow and quest item IDs retain their `quest/` subfolders. Use the matching DE resource pack and recreate items or displays carrying the previous IDs when updating an existing world.

## Fire bow combat

The [Fire bow](data/zbk_der_eisendrache/function/combat/weapons/guns/fire_bow/README.md) has a lingering normal-shot burn and charged volcanic prisons that burn their victims, spread to nearby zombies on the original impact's timer, and erupt after a delay. It uses the shared bow inventory and draw input. Use the matching DE resource pack for the prison shards.

## Wolf and Void bow combat

The [Wolf bow](data/zbk_der_eisendrache/function/combat/weapons/guns/wolf_bow/README.md) has a normal cyan blast that slows enemies and a charged piercing blast with rising soul silhouettes. The [Void bow](data/zbk_der_eisendrache/function/combat/weapons/guns/void_bow/README.md) has a normal blast with one seeking skull and a charged energy column with six skulls that restrain and consume ordinary enemies. Both use shared bow input and one-arrow/two-arrow ammo costs. Install the matching DE resource pack for their original runtime models.

## Getting bows

Open Player Tools > Weapons > Wonder Weapons to equip the Base Bow, Electric, Fire, Wolf or Void. These buttons appear while Der Eisendrache is active, alongside the Ray Gun. Each selection uses the normal weapon-slot assignment and ammo setup. Base Bow gives the original bow directly, without requiring dragon-head completion or advancing quest progress. Selections from a stale dialog are rejected after switching maps.

## Fire bow quest start

The [Fire clock](data/zbk_der_eisendrache/function/quest/bows/fire/clock/README.md) uses a fixed 3x3 wall centered on overworld block `158 168 -111`, with the clock facing west. Shoot the red wall symbol with any ZBK bow to reveal the recessed stained-glass clock and drop the broken Fire arrow with sound and flame effects, then right-click to bind the quest. No marker setup is required. Exact wall restoration and reset commands are documented with the feature. The [rocket-test rock](data/zbk_der_eisendrache/function/quest/bows/fire/rocket_rock/README.md) then opens a ten-second Base Bow shot window after the test doors fully reopen. Hitting the glowing fixed rock launches a flame trail to the castle fireball.

Original and Electric bow shots use the shared weapon raycast, alongside the other bow profiles, so wall and quest targets receive both quick and charged hits.

## Fire bow airborne circles

After unlocking the castle fireball, the Fire quest owner shoots [three fixed courtyard circles](data/zbk_der_eisendrache/function/quest/fire_ring/README.md) with the Base Bow during jump-pad rides. Fire-orange surfaces fill only their recessed gaps while riding; successful hits play a sound and remain lit after landing. Each circle counts once, and the third hit completes this stage.

## Bow test menu

Operators can run `function zbk_der_eisendrache:debug_bows` for the hidden [Electric and Fire quest test dialogs](data/zbk_der_eisendrache/function/quest/bows/debug/README.md). Choose a bow, then a stage shortcut or preview. These controls are separate from normal gameplay menus.
