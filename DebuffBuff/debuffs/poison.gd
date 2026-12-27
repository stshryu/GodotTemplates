class_name PoisonDebuff
extends Resource

var target: Entity
var total_damage: float
var total_duration: float
var total_intervals: int
var _damage_per_tick: float
var _interval_timeout: float

func _ready() -> void:
	pass
	
func setup(apply_target: Entity, damage: float, duration: float, intervals: int = 5) -> void:
	target = apply_target
	total_duration = duration
	total_damage = damage
	total_intervals = intervals
	dot_setup()
	
func dot_setup() -> void:
	_damage_per_tick = snappedf((total_damage / float(total_intervals)), 0.01)
	_interval_timeout = snappedf((total_duration / float(total_intervals)), 0.01)
	
func apply_effect() -> void:
	pass
