# Wolf bow

Weapon ID 18 uses the shared bow inventory and draw input. Give it while Der Eisendrache is active:

```mcfunction
function zbk_der_eisendrache:combat/weapons/guns/wolf_bow/give/main
```

Normal shots cost one arrow. Drawing for at least 20 ticks costs two arrows and selects the charged shot. With only one arrow remaining, a full draw falls back to normal. All three slots use this behavior.

## Shot effects

The normal shot creates a cyan impact blast. Eligible zombies and dogs within 2.5 blocks take 35 damage and receive a 65 percent movement-speed reduction for 40 loaded ticks. Repeated hits refresh the slow. Its named attribute modifier is removed independently of Widow's Wine and other movement modifiers.

The charged shot pierces enemies along the shared straight ray, stopping at solid terrain, unloaded terrain or the shared 100-block range limit. Each enemy impact and the final wall impact apply a 2.5-block blast. Eligible ordinary enemies take lethal remaining-health damage at most once per shot, including enemies reached by overlapping blasts. Cyan trails and original humanoid soul displays accompany the blast; souls rise for 20 ticks. These are spirit silhouettes, not wolf-shaped summons. Misses produce a trail but no impact blast.

Damage and timing are ZBK tuning, not measured Black Ops III values. The current presentation uses particles, original item models and vanilla sonic-boom audio alongside the existing bow release sound. It does not impart physical knockback or alter terrain. Impact blasts use radial distance and can reach around thin walls; the projectile itself stops at the wall.

## Ownership and lifecycle

Damage uses the shared blast pipeline with the original shooter ID, preserving points, Double Points, Insta-Kill, kill statistics, loot and kill notifications. It adds no generic bow explosion, elemental proc, headshot multiplier or crawler conversion. Only ordinary zombified piglins and wolves are targeted. Element-, gun- and explosion-immune enemies, combat-ignored entities, decoys and turned zombies are excluded; Panzers are not affected.

Wolf does not claim or clear the shared stun flag, so its slow cannot release Fire, Void or Electric prisoners. Slows and soul displays store their owner and reset epoch. Initialization, reload, map deselection, owner departure and invalid epochs remove owned effects. Unloaded timers pause and recover when loaded. A later normal hit transfers the refreshed slow to that shot's owner. Soul displays are capped at 32 per owner across loaded dimensions; damage still applies at the visual cap.

`shoot/` dispatches profiles and ammo; `impact/` owns core pre-impact requests; `effects/` handles damage and movement modifiers; `visuals/` owns trails and soul displays. The root lifecycle functions run orphan recovery before the map's active-provider guard. The matching resource item is `zbk_der_eisendrache:quest/bows/wolf/soul`.

## Validation

Isolated Minecraft 26.3 fixtures cover normal damage and slow ownership, other-modifier preservation, charged lethal damage, immunity, actual piercing through separated enemies, wall stopping, owner/epoch cleanup, reload, all slots and last-arrow fallback. Shot fixtures use synthetic non-player executors. Real client input, online player point balances, audio, model appearance and VR presentation require an in-game check.
