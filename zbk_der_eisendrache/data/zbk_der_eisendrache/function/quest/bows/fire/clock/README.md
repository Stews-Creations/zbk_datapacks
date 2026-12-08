# Fire bow clock and broken arrow

The first Fire upgrade step is fixed to the Der Eisendrache wall centered on block `158 168 -111` in the overworld. No placement or wall-marking commands are needed. A quick or charged shot from any ZBK bow breaks the opening, reveals the west-facing blue clock and drops the broken Fire arrow. Right-click the arrow to bind the quest through [shared bow binding](../../binding/README.md). Later Fire objectives and the upgraded-weapon reward are separate.

## Fixed layout

| Part | Position |
| --- | --- |
| Breakable wall | X 158, Y 167 through 169, Z -112 through -110 (3x3, one block deep) |
| Center block before first reveal | Cobblestone stairs at 158 168 -111, facing east, bottom half, straight, not waterlogged |
| Clock center | 158.98 168.5 -110.5, yaw 90 (west, into the room), scale 2.5 |
| Arrow landing base | 157.0 167.0 -110.5, yaw 90; arrow display rests at Y 167.6 |

The wall coordinates and model positions are defined in this module, and the hit volume is `zbk_der_eisendrache:fire_clock_wall`. Existing marker placements do not position this quest. The arrow's internal marker is a disposable adapter for shared binding, recreated from the fixed location after reveal.

## In-game test

With the base and DE datapacks installed and Der Eisendrache active, reload and give yourself the original bow:

```mcfunction
reload
function zbk_der_eisendrache:combat/weapons/guns/bow/give/main
```

Press F3+T with the matching DE resource pack enabled. Shoot the wall at `158 168 -111`, then right-click the landed arrow. Original, Electric, Fire, Wolf and Void bows qualify; vanilla bows do not use the ZBK weapon raycast. Non-bow shots, other dimensions and hits outside the nine-block opening cannot unlock it. Accepted hits consume normal ammo and stop before combat explosion or elemental effects. The arrow falls over 12 ticks after a one-tick display setup; repeated hits cannot duplicate it.

Reset only the Fire step, restoring its wall and clearing Fire ownership and availability:

```mcfunction
function zbk_der_eisendrache:quest/bows/fire/clock/initialize
```

Reload, game reset and provider deselection also reset this step. Switching bound quests preserves the reveal and returns the available Fire arrow without rebuilding the wall. The clock's appearance and arrow landing height should be checked in the real map.

## Exact wall restoration

The first valid shot saves the original nine blocks before removing any. The center must match the supplied stair state and no selected block may contain block-entity data. Both the wall chunk and snapshot chunk must be loaded. If validation or the snapshot fails, the wall remains intact and the quest stays sealed.

The snapshot is stored at X 0, Y 64..66, Z -1056..-1054 in `zbk:door_storage`. It is captured once and retained across resets and reloads, preserving the actual mix of wall materials and stair states. Save this dimension along with the map world. This is saved wall data, not an authored entity placement. Reset waits for unloaded chunks and retries when the map is active; it never replaces a saved snapshot with the opened wall. Do not manually remove the snapshot or `fixed_saved` state.

## State and lifecycle

`#clock de_fq_stage` is 0 sealed, 1 dropping, or 2 revealed; `de_fq_timer` counts down the drop. Storage `zbk_der_eisendrache:fire_quest` retains `fixed_saved` and a pending `fixed_broken` flag. Shared binding owns `#2 de_bow_ready`, `de_bow_owner` and `de_bow_started`. The stage is independent of the loaded displays and arrow marker.

Load defines objectives and loads the snapshot chunk. Initialization clears only Fire progression and requests restoration in the overworld. Tick reconstructs missing revealed presentation at the fixed coordinates, advances the falling arrow and retries pending restoration. `events/fire_bow_clock_shot` validates the actual weapon slot and ray position before dispatching the reveal. Generated model geometry contains no quest logic.

Existing prototype wall selections are restored and retired automatically once all their old markers are loaded. Their separate snapshot slots remain available until restoration succeeds; incomplete selections block the new reveal. No new Fire test-arrow fixtures are allowed. Wolf and Void test fixtures are unchanged.

## Verification

Use an isolated server to check the exact target bounds, all five bow profiles, wrong-weapon and wrong-dimension rejection, snapshot failure, original stair restoration, repeated hits, binding presentation, reset, reload, unloaded-wall retry and retirement of prototype placements. Real-client rendering and interaction targeting require an in-game check.

## Wall symbol, clock and arrow effects

While sealed, a red painted fire rune sits on the west wall face at X 157.985. It disappears on reveal and is rebuilt after reset. Both clock and rune apply an explicit 180-degree model rotation for the fixed item-display context; the rune uses brightness 12 so its painted strokes remain visible in the dim room. The clock is recessed at X 158.98: its back sits 0.02 blocks in front of the backing wall at X 159, and its shallow front relief projects into the opening. Original model geometry forms a blue stained-glass ring with pale Roman numerals, a bronze rim, a dark cavity and an offset six-spoke wheel.

The arrow reveal plays a positional fire-charge/blaze burst at `157 167.6 -110.5`, with flame and smoke particles. Landing adds a campfire crackle. Unclaimed arrows emit small flames and smoke every four ticks and a quiet fire ambience cue every 60 ticks within 12 blocks. Claiming the quest stops new emissions; releasing it resumes them. These are cosmetic particles and short vanilla sounds, with no placed fire, damage or light blocks. Reset and map cleanup remove the rune and clear effect timing; resource reload with F3+T loads the new models and material palette.

## Broken masonry opening

Reveal removes the center of the saved wall but leaves cobblestone/mossy slab remnants in its four corners. Twelve shallow masonry fragments form uneven top, side and bottom edges in front of the recessed clock, obscuring portions of the outer rim like a broken wall. All pieces stay within X 158..159, Y 167..170, Z -112..-109; no neighboring wall or floor blocks are edited. Fragment displays use world lighting and have no collision. The real corner slabs retain normal block collision.

Reset restores the original nine saved blocks, including their exact states, and removes all fragment displays through the quest runtime cleanup. Revealed fragments reconstruct if their runtime is lost; their appearance is independent of arrow ownership. The red symbol and clock orientation are unchanged.

The side bands span Y 167.5..169.5 continuously and meet the corner slabs without intersecting them. Their full recess depth reaches the backing wall, closing the previous seams. Front faces are inset 0.004 blocks from the original wall face to avoid coplanar overlap.

Reveal plays a louder stone-break cue on the room side of the opening. Nine cosmetic block-display chips then move outward and downward, rotating and shrinking over ten ticks; a gravel settling cue plays midway through the drop. Landing removes the chips. Reset/map cleanup also removes them, and reconstruction never replays the break animation or audio.

Masonry display coordinates use explicit decimal X/Z values so entity summoning preserves the authored edge positions without half-block centering. The left band sits at Z -112.0, and the first top/bottom pieces begin at Z -111.0.
