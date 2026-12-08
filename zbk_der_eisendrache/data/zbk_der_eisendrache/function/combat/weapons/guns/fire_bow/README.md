# Fire bow

Weapon ID 17 uses shared bow inventory and charge input with its own impact effects. Give it while Der Eisendrache is active:

```mcfunction
function zbk_der_eisendrache:combat/weapons/guns/fire_bow/give/main
```

Normal releases cost one arrow. Holding for 20 ticks (1 second) costs two arrows and selects the charged effect. A fully drawn bow with one arrow remaining falls back to a normal shot. All three weapon slots use the same behavior. An enemy or solid-block impact consumes one effect request; misses create no lingering effect. The Fire profile does not add the original bow's direct explosion or crawler conversion.

## Normal shot

The impact leaves a small flame/smoke area for 60 loaded ticks (3 seconds). Every 10 ticks, beginning on its first runtime tick, it deals 12 damage to eligible zombies and dogs within 2.5 blocks. Later arrivals can take subsequent pulses; leaving the area stops damage. This is simulated fire damage, so it does not place lava or fire blocks or depend on a mob's native fire vulnerability.

## Charged shot

On impact, eligible grounded zombies and dogs within 4 blocks are enclosed in individual volcanic prisons. Each prison has eight model shards that rise for 12 ticks, hold the victim at its captured position, and erupt after 60 ticks. The eruption deals lethal remaining-health damage to eligible ordinary zombies and dogs within 2.5 blocks of that prison, including later arrivals. Rock fragments spread and disappear over the next 20 ticks. Flames and smoke surround held victims, which take 2 damage every 10 ticks starting on the first held tick (12 damage total before the eruption). This damage uses the original shooter and the same immunity rules as normal burn damage; Panzers remain stun-only. A victim killed during the burn ends its prison early.

Burning prisons spread to eligible grounded zombies and dogs within 2.5 blocks. The first charged impact sets a shared 60-game-tick spread window, with pulses on its 10-tick boundaries. Descendants inherit that original deadline and next boundary: new captures never restart or extend the spread clock, and cannot cascade again during the same pulse. An unloaded prison skips missed pulses when it resumes; it does not restart the window. Each new prison still has its own 60-loaded-tick hold/burn/eruption sequence. Spread preserves the original owner, respects the 24-center cap, and cannot steal an enemy already stunned by Fire, Electric or Void. Spread does not capture additional Panzers.

An active Panzer outside its spawn descent can also be imprisoned. Its attacks and paired animation are interrupted, and it is released after 100 ticks (5 seconds). The eruption can kill nearby ordinary enemies but never applies ordinary-enemy lethal damage to the Panzer. Other iron golems are excluded. The normal burn area does not damage bosses.

These are ZBK tuning values, not measured Black Ops III timings or damage. The volcanic shard is an original ZBK model and texture, rendered through item displays. No BO3 model or texture extraction is required. The matching resource item is `zbk_der_eisendrache:quest/bows/fire/shard`. Existing bow firing audio is retained, with vanilla fire-charge and explosion cues for impact and eruption.

## Ownership and cleanup

Every center stores a unique `de_fire_id`, original shooter ID in `de_fire_owner`, age, mode and reset epoch. Delayed damage restores its shooter before using the shared blast damage/kill pipeline. This retains points, Double Points, Insta-Kill, kill statistics, loot and quest kill notifications. It does not apply Deadshot, Pack-a-Punch multipliers, additional elemental procs, or crawler conversion.

Element-, gun- and explosion-immune enemies, dead entities, combat-ignored entities, turned zombies and decoys are excluded. Fire capture claims `de_fire_held` and the shared `zbk.enemy_stunned` flag only when no other stun owns the target. Electric capture therefore cannot take a Fire prisoner. Electric cleanup and held processing are limited to Electric's own positive storm links. Widow's Wine movement modifiers are not removed by Fire release.

Capture saves the original AI/gravity flags. Expiry, owner departure, reset, map deselection, missing center or an invalidated reset epoch restores those flags and removes Fire's ownership. A dead victim ends its prison early. Unloaded effects pause; a reset epoch invalidates them when loaded again. Unloaded victims recover when their matching center is absent. Transient effects are not saved map placements and are not reconstructed on initialization.

Loaded centers are capped at 24 per shooter across dimensions, including normal burn areas. At the cap, additional centers are skipped without evicting another player's effects; the fired shot still consumes ammo. Each prison adds eight non-colliding display entities. Unique links keep overlapping shots and different owners separate.

## Module structure

| Path | Responsibility |
| --- | --- |
| `give/`, `shoot/` | Inventory entry and shared-input shot dispatch |
| `impact/` | One-shot enemy/block interception and mode dispatch |
| `effects/` | Owned centers, normal damage pulses, shared damage entry and removal |
| `prison/` | Capture, anchoring, eruption and restoration |
| `visuals/` | Shard creation, linking and pose selection |
| `poses/` | Generated display transforms only |

`on_load` defines state and invalidates previous runtime. `initialize` releases loaded prisoners and clears effects. `on_tick` runs before the DE active-provider guard so orphan recovery also works after map deselection. Shared input remains in `../bow/`; integration subscribes to the core pre-damage and pre-block-explosion request hooks.

## Validation

Check normal/charged selection and last-arrow fallback in all slots, enemy and ground impacts, misses, burn cadence and immunity, overlapping owners, Panzer release, Electric coexistence, original flag restoration, orphan recovery and reset/reload. Client appearance, audio balance and VR presentation require in-game validation separately from server tests.

The isolated Minecraft 26.3 fixtures cover burn cadence, immunity, prison eruption/collateral, link ownership, Electric coexistence, flag restoration, Panzer-controller survival, reset/owner-loss/orphan cleanup, all-slot ammo selection, last-arrow fallback and misses. Shot-dispatch fixtures use synthetic non-player executors. Online player point balances, real input, complete Panzer model animation and client/VR presentation remain separate integration checks.
