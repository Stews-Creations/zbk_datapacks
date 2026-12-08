# Void bow

Weapon ID 19 uses the shared bow inventory and draw input. Give it while Der Eisendrache is active:

```mcfunction
function zbk_der_eisendrache:combat/weapons/guns/void_bow/give/main
```

Normal shots cost one arrow. Drawing for at least 20 ticks costs two arrows and selects the charged shot. With only one arrow remaining, a full draw falls back to normal. All three slots use this behavior. An enemy or solid-block impact consumes one effect request; misses create no skulls or column.

## Shot effects

The normal shot deals a 20-damage blast to eligible zombies and dogs within 2 blocks, then creates one seeking skull. The skull can consume up to three targets before disappearing.

The charged shot creates a purple column with a bright central particle effect, lasting 40 loaded ticks, and six seeking skulls. Each charged skull can consume one target. Skulls remain independent of the column and can survive after it fades. This is an impact column, not a physics suction vortex.

Skulls seek the nearest eligible, unstunned ordinary zombie or dog within 12 blocks. They travel directly toward it at 0.5 blocks per tick, with collision samples every 0.25 blocks. Solid terrain blocks travel; skulls do not navigate around obstacles. On arrival, a skull reserves one victim, suppresses AI, gravity and motion, and consumes it after 20 ticks using lethal remaining-health damage. A normal skull then seeks another victim. A skull expires after 120 loaded ticks even if it never finds a target. Killed or newly immune victims are released without being consumed; their reserved attempt still uses a skull's target budget.

These are ZBK tuning values, not measured Black Ops III damage or timings. Original skull models, purple particles and vanilla evoker sounds supply the presentation. No extracted BO3 models, textures or audio are required. The matching resource item is `zbk_der_eisendrache:quest/bows/void/seeker`.

## Ownership and lifecycle

Every skull has a unique link ID, owner ID and reset epoch. Only one skull can reserve a victim. Capture skips the shared `zbk.enemy_stunned` flag, so it cannot steal a Fire prison or Electric storm victim. Void release removes only its own reservation and restores the victim's original AI and gravity flags. Other movement modifiers are untouched. Panzers and other bosses are not captured or damaged.

The shared blast pipeline preserves the original shooter's points, Double Points, Insta-Kill, kill statistics, loot and kill notifications. There are no additional elemental procs, headshot multipliers, generic bow explosions or crawler conversion. Element-, gun- and explosion-immune enemies, combat-ignored entities, turned zombies and decoys are excluded. Immunity is checked again before consumption.

Expiry, owner departure, reset, reload, map deselection, missing skull or an invalid epoch releases the reservation. Unloaded effects pause; recovery runs when they load again, including while this map is inactive. Loaded columns are capped at three and skulls at 18 per owner across dimensions. Additional effects are skipped at the cap; shots still consume ammo. Another player's effects do not consume the shooter's budget. Columns can appear at the skull cap without creating additional skulls.

`shoot/` handles profile and ammo dispatch; `impact/` intercepts core requests; `effects/` owns runtime configuration and cleanup; `portal/` renders the column; `skull/` handles seeking and consumption; `target/` owns reservations and restoration. Root lifecycle functions run recovery before the map's active-provider guard.

## Validation

Isolated Minecraft 26.3 fixtures cover normal blast damage, repeated seeking and three-target budget, six charged skulls, column expiry independent of skulls, exclusive reservation, immunity, Fire/Electric coexistence, AI/gravity restoration, orphan/owner/map/reset cleanup, per-owner caps, reload, all slots and last-arrow fallback. Shot fixtures use synthetic non-player executors. Real client input, online player point balances, audio, model appearance and VR presentation require an in-game check.
