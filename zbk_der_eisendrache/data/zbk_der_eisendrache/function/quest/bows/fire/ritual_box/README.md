# Fire bow ritual box

The fixed downstairs Fire box is at `182.375 135.375 -100.6875` in the overworld. Its existing decorative model remains in place. A persistent marker reconstructs the phase-specific arrow, interaction and reward.

Only the current bound Fire quest owner, after collecting the reforged arrow (`#orb_state de_ft_state = 5`), can place the arrow, offer the Base Bow or collect the upgraded bow. Downed players, spectators, wrong owners and earlier quest steps are rejected. Interactions resolve the actual clicker's UUID within six blocks. A reward also requires the original depositor's ID; changing ownership never transfers a deposited weapon.

1. Right-click to place the arrow and start collection. The normal global Max Ammo activates once.
2. Kill 15 zombified piglins within five blocks of the box. Only kills credited to the current Fire owner count. Ordinary piglins work outside a match, including native melee through the existing Fire soul-credit loot wrapper. Custom loot is preserved. Fire souls travel to the box.
3. At 15 souls, hold the selected Base Bow visibly in the offhand and interact. It is deposited with its slot, ammo, tier and element saved for cancellation.
4. After a five-second fire beam, the depositor may collect the Fire Bow (weapon ID 17) if still the Fire quest owner. A free usable slot is required; full inventories wait without overwriting weapons. The reward is available once.

`#phase de_fb_state` is empty (0), collecting (1), charged (2), beam (3), reward (4), or claimed (5). `#souls de_fb_souls` caps at 15. Presentation rebuilds do not repeat Max Ammo or reset souls. Earlier Fire quest resets cancel the exchange and refund the original bow when a slot is available, including after reconnect. Electric box state remains separate. The four-segment Fire HUD remains full during the box step.

## Sounds

The Fire box reuses the Electric ritual sounds with identical timing and audience: `arrow_reforged` plays globally when the fifteenth soul arrives; `ritual_bow_place` plays to the depositor when offering the Base Bow, alongside positional `bow_upgrade` for players within ten blocks; `bow_pickup` plays to the depositor when the five-second beam finishes. Reconstruction and rejected interactions do not replay these cues. Initial arrow placement retains the standard global Max Ammo sound.

## Test shortcut

```mcfunction
/function zbk_der_eisendrache:quest/bows/fire/trail/management/test_arrow
```

This binds Fire, completes and collects the full arrow, gives the Base Bow and 5,000 points through the existing test setup, and teleports to the empty Fire box. Right-click to begin collecting souls. Repeating it resets the exchange safely.

To skip soul collection and test the bow exchange and its sounds immediately:

```mcfunction
/function zbk_der_eisendrache:quest/bows/fire/ritual_box/management/test_charged
```

This runs the full-arrow setup, fills the box to 15 souls, and plays the normal global charged cue. Hold the supplied Base Bow and right-click to offer it, then collect the Fire Bow after the beam. Repeating the command restarts the test.
