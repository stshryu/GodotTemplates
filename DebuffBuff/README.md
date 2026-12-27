# Debuff and Buff Engine Implementation 

This engine implementation should look to use the tweens, and chained tweens logic to transiently add things into the scene tree to track debuffs independently on different targets.

## Design and Setup

Using tweens to process each debuff and application.

1. A `poison` is should be considered active when it enters the `GlobalDebuffTweenContainer` 
	a. The `GlobalDebuffTweenContainer` is a Node2D that lives in the base of the scene
	b. A signal: `EventBus.fetch_debuff_container` can be emitted to fetch the container.
	c. A linked signal: `EventBus.recieve_debuff_container` can be linked to the child method that needs to recieve it.
	d. It contains the four components of a poison:
		1. `damage`
		2. `duration`
		3. `intervals`
		4. `target`
2. The `master_debuff_key` should recieve an entry into the dictionary that holds which target is being affected and the tween id.
```
master_debuff_key = {
	target_1: {
		poison: [
			<tween_gid_1>,
			<tween_gid_2>
		],
		burn: [
			<tween_gid_3>,
			<tween_gid_4>
		]
	},
	target_2: {
		poison: [
			<tween_gid_5>
		]
	}
}
```

3. When the `poison` is being activated, 2 private values will be initialized.
	a. `_damage_per_tick` - The `damage` divided by `intervals`
	b. `_interval_timeout` - The `duration` divided by `intervals`
4. A tween will be instantiated to affect the `target`. In poisons case it can turn the player slightly green.
	a. When it is initially added to the scene, it will create the tween with a tween factory that should have:
		1. A `Timer` object with a timeout that occurs every `tick` that re-creates a tween once it times out, with an updated duration
			b. We can also do: `_interval_timeout` mapped to `set_delay(timeout)` should delay the tween after its effect **(Tween determines the new tween behavior)**
			a. We can also consider using `set_loops(int)` and `tween_interval(int)` to achieve a similar effect **(Same tween exists throughout the entire lifetime of the poison)**
		2. `_damage_per_tick` is mapped to an `apply_effect(damage, target)` method that specifies how much damage should be applied to `target`
	b. Once it's effect is done (depending on implementation of `a` above) we will create a new tween, or loop the already existing tween.
5. Once a tween is finished looping (no more ticks left, or original tween is deleted) we delete it from the container, and the debuff is done.
6. In the base scene: `master_debuff_key` is a dictionary that holds a K:V pairs of targets, and the tween holding their debuff.
	a. Targets of debuffs should be able to cleanse, and this key should be helpful in organizing those.
	
