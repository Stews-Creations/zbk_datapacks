# Fire bow airborne circles

After the [rocket-test rock](../bows/fire/rocket_rock/README.md) launches the castle fireball, the bound Fire quest owner must shoot anywhere inside three courtyard circles with the Base Bow after a jump-pad launch and before touching the ground. Quick and charged shots use the same validation. Other players, guns, upgraded bows and ordinary jumping or creative flight cannot complete a circle.

## Fixed layout and presentation

| Circle | Overworld center block |
| --- | --- |
| 1 | `140 160 -97` |
| 2 | `159 162 -58` |
| 3 | `126 135 -22` |

Each scans the same seven-by-seven footprint excluding the four outer square corners, while retaining the stepped corner stair cells. This excludes unrelated recesses outside the outer ring and includes the stair gaps three blocks from the center, including the east-facing stair at `162 162 -58`. Full stone within the footprint remains untouched. Fire-orange gap models fill only the empty portions of those cells at the supplied center-block Y. Bottom/top slabs and all stair facings, halves and corner shapes retain their stone and receive redstone only in their empty half-block regions. Air cells require a supporting block below. Full blocks, double slabs, waterlogged blocks and covered cells are skipped. Displays do not change map blocks, place lava or inflict damage. Their exact fit to existing slabs and gaps needs an in-map check.

Uncompleted circles show while the Fire quest owner is airborne from a jump-pad launch, including the fall after dismount. A hit from a qualifying airborne release plays a confirmation sound at every player's own position, regardless of distance or dimension, plus a positional fire-charge sound with flames at the circle. That circle stays lit after landing. Missed circles disappear when the owner lands and reappear on the next ride. The third success adds a global level-up cue, also played at each player's own position. No chat message or title is displayed.

## Ride and hit validation

`management/track_flight` opens a per-player `de_fc_flight` window only on a genuine active jump-pad vehicle. That window survives removal of `jump_pad_flying`, vehicle cleanup and dismount while the player remains airborne. Actual `OnGround` contact closes it; ordinary jumping cannot reopen it. Reset, downing, changing dimension or losing Fire ownership also clears it. At bow release, `interactions/capture_shot` snapshots this eligibility, the Base Bow and available ammo into the shooter's `de_fc_shot` score. Hits use that snapshot rather than rechecking ground contact or the current weapon. Landing after release does not revoke the shot.

The current Base Bow resolves its raycast in the release command chain, with no delayed native arrow entity. The eligibility snapshot lasts for that shot and is cleared by `events/bow_shot_finished`; each release starts with a fresh snapshot. Any future asynchronous projectile must carry its own copy instead of retaining this per-shooter score. Both the interaction and solid-block impact hooks accept the full rounded area inside and on the outer ring, including its solid stone interior. A separate area interaction keeps ray checks active over the center. Outside corner cells and terrain beyond the ring do not count. A derived interaction entity keeps the core raycast's proximity gate active. A valid shot consumes the ray, counts once, and leaves unrelated targets unchanged.

## Progress and lifecycle

`#1`, `#2` and `#3 de_fc_done` hold each circle's completion (0 or 1); `#total de_fc_done` counts successful circles. These scores are authoritative and shared across Fire quest owners. Rebinding does not reset them. Completed presentation reconstructs as its chunks load. Missing display assemblies or interaction targets rebuild without replaying completion audio.

Load creates the objective. The existing quest lifecycle calls tick and initialization. Resetting the Fire rock or clock also resets all circles. Reload, game reset and map cleanup clear progress and runtime. Old authored `fire_ring_courtyard` assemblies are hidden during initialization; the obsolete native-arrow proximity implementation is no longer used.

Reset only the circles while retaining the castle fireball and Fire binding:

```mcfunction
function zbk_der_eisendrache:quest/fire_ring/initialize
```

Use the normal jump pads to test. Complete the castle-fireball step, bind the Fire arrow, equip the Base Bow, and shoot a fiery gap before landing. Verify all three shapes against the map, then confirm missed surfaces disappear and successful ones remain. Server checks cannot certify client appearance or audio.

## One-command test setup

Run as a player in overworld chat while Der Eisendrache is active:

```mcfunction
function zbk_der_eisendrache:quest/fire_ring/management/test
```

This operator shortcut binds Fire to the caller, skips to castle-fireball completion, resets the three circles, gives the Base Bow, adds 5,000 points to the caller on each use, and unlocks loaded jump pads through their normal unlock operation. While test mode remains enabled, locked pads unlock as their chunks load. Resetting the circles, reloading or resetting the game disables automatic test unlocking; it does not change persistent pad configuration. Normal jump-pad prices still apply.

## Persistent geometry preview

```mcfunction
function zbk_der_eisendrache:quest/fire_ring/management/show_all
```

Shows all three gap fills as their chunks load without requiring progression, ownership or a jump-pad ride. This sets only a preview flag; normal airborne hit validation remains active, and no circle is completed. Disable with `management/hide_preview`, reset the circles, rerun the test setup, or reload. Completed circles retain their normal visibility when preview is disabled.

Each gap uses one native item model with continuous UVs across its empty subcells and a custom orange-amber ember texture. Internal faces and subcell spacing are removed. Upper surfaces sit 0.1 blocks below the stone rim; the horizontal shape is unchanged. Hit volumes still reach the gap opening so the block raycast can register shots toward the recessed surface. The matching DE resource pack is required; refresh it with F3+T.

The matching resource pack animates the ember material with a smooth four-second loop. This is client-side texture animation; quest timing, inset depth and hitboxes are unchanged.

Fill models select mirrored UV variants from world X/Z parity. Adjacent blocks sample the same texture edge throughout the animation, preventing brightness borders between independently drawn gap pieces. Shape, inset depth and hitboxes are unchanged.

## Ring souls

After all three airborne targets are hit, the bound Fire quest owner can stand on the ground anywhere inside a ring to charge it. Small fire particles around their feet indicate eligibility. Kills of any zombified piglin credited to that player add one soul to that ring, regardless of weapon or wave tags. Spawn eggs and manually summoned pigmen work without a running match; the DE provider must still be active. Custom combat uses its credited shooter, and native deaths carry the credited player UUID in a temporary loot item consumed by the ring collector. While the rings are ready, default-loot pigmen receive a native-credit loot wrapper that delegates all normal drops to the core piglin table. Authored custom loot tables are preserved; custom combat still reports those pigmen directly. A per-victim tag prevents double credit across both paths; uncredited deaths do not count. Downed players, spectators, immunity-tool holders, airborne players and other players cannot charge it. Each ring retains its own progress when the owner leaves and caps at 10 kills.

Fire souls travel from defeated zombies into the occupied ring. The tenth soul launches a fireball at 0.8 model scale along a four-second flame trail to the castle orb at `159.5 180.5 -57.5`. Launch and arrival cues play for all players. Soul credit is saved when the kill is accepted; cosmetic travel cannot lose it. A five-second fallback launches the charge if the last cosmetic soul is unavailable.

`de_fs_souls` stores each ring's 0-10 count. `de_fs_stage` stores collecting (0), awaiting final soul (1), fireball traveling (2), and delivered (3); `#total` counts delivered charges. Runtime anchors and effects are derived from this state. Circle initialization clears counts, flights and runtime entities.

Skip directly to soul collection with all three rings hit:

```mcfunction
function zbk_der_eisendrache:quest/fire_ring/management/test_complete
```

This includes the normal test setup: Fire ownership, Base Bow, 5,000 points and unlocked jump pads. Soul counts start empty. Test with credited zombie kills while standing inside each ring; all three airborne hits must be complete before any kills count.

Completed soul rings turn dark burnt orange as soon as their tenth soul is credited. The same animated fill and seamless UVs remain; a custom-model-data color tint distinguishes completed rings from the bright orange rings still collecting. The tint reconstructs from saved soul counts after chunk loading and clears on reset.

After all three charges arrive, continue to the [clock and fireplace symbols](../bows/fire/symbols/README.md). That module's test shortcut completes the soul stage directly.

After all three airborne shots succeed, ring interaction entities are removed immediately and are no longer reconstructed. The fire displays and soul-collection areas remain active. Resetting the airborne step permits shot targets to rebuild again.

The subsequent clock-symbol reveal relights its matching ring: cross selects ring 3, three arrows ring 1, and two arrows ring 2. The other completed rings remain dark; soul progress and retired shot hitboxes are unchanged.
