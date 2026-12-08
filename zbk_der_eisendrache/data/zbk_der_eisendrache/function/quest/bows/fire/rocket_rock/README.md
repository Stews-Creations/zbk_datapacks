# Fire bow rocket-test rock

After claiming the Fire arrow, a completed rocket test opens a 200-tick (10-second) opportunity once its safety doors have fully reopened. The permanent two-block-tall stone slab has a circular recess in its upper half. Only this recess lights up during the window; the stone retains world lighting and never uses a glowing outline. Its bound Fire quest owner must hit it with the Base Bow; quick and charged shots work. A miss darkens the rock until the next test. Guns, upgraded bows, downed players and other players cannot advance it.

## Fixed map layout

The target block is overworld `81 83 81`. Approach facing south: the rock's front faces north. Its display is centered at `81.5 84.0 80.92`, projecting from the north face of the supplied polished-deepslate block. The block is preserved as backing. One continuous dark polished-blackstone texture spans the stone at block-scale detail. Rounded, chipped shoulders and a shallow raised rim define the silhouette. The inset compensates for the narrower display scale so it stays circular in world space. A dark-orange terracotta circle remains visible while idle and lights up during the shooting window. The slab retains its two-block model height, with a narrower 1.125-block body and reduced depth. It leans eight degrees toward the left-hand wall when approached facing south; the lit inset shares the same transform. The upper recess, centered at `81.552 84.371 80.77`, signals the shooting window. Only the upper orange circle accepts hits, with a small edge allowance: X 81.202..81.902, Y 84.0..84.75. The lower stone does not count. A derived interaction hitbox keeps the core raycast target check active without requiring another nearby interaction. No placement markers or authoring commands are needed.

A successful hit launches a four-second flame trail along a fixed rising arc to `159.5 180.5 -57.5`, centered on the supplied castle block `159 180 -58`. A three-block orange-glass sphere containing animated cosmetic lava appears there and continues emitting flames. Both models are cosmetic, with no fire placement, explosions or damage. The castle backing block is also preserved. Install the matching resource pack and press F3+T to load the models.

## Progress and lifecycle

`#rock de_fr_stage` is 0 idle, 1 vulnerable, 2 in flight or 3 castle fireball. `de_fr_timer` counts down the window. `de_fr_fx` limits ambient effects to every four ticks. The fixed trajectory samples in `animations/path` are copied into transient `fire_quest flight` storage and consumed one per tick. Geometry contains no gameplay logic.

Progress is shared across quest owners; switching bindings does not reset it. The rock remains visible before claiming the arrow and after completing the step. Runtime displays reconstruct when their chunks load. A flight also completes when its destination chunk is unloaded; the sphere reconstructs when that chunk loads. Repeated shots and later tests cannot duplicate the successful sequence.

Reload, game reset, map cleanup and resetting the Fire clock clear this step. To reset only the rock and castle fireball while keeping the arrow binding:

```mcfunction
function zbk_der_eisendrache:quest/bows/fire/rocket_rock/initialize
```

For a quick timing test after binding the Fire arrow and equipping the Base Bow:

```mcfunction
function zbk_der_eisendrache:quest/bows/fire/rocket_rock/sequence/open_window
```

This uses the normal prerequisite checks and does not grant an arrow or change ownership. The production trigger is `rocket_test_launch/sequence/complete`. Both the ray interaction and solid-block impact hooks route to the same owner, weapon and fixed-position validation. Check the model alignment, audible launch and distant flame trail in a real client; server checks do not certify rendering.

The recessed orange circle and its stone rim are scaled down by 25 percent around the same center. The rounded outer silhouette, lean and upper-circle shot targeting are unchanged.
