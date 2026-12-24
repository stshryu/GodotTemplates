class_name PoisonDebuff
extends Resource

var target: Entity
var total_damage: float
var total_duration: float
var intervals: int
var _damage_per_tick: float
var _interval_timeout: float

func _ready() -> void:
	pass
	
func setup(apply_target: Entity, damage: float, duration: float, intervals: int = 5) -> void:
	target = apply_target
	total_duration = duration
	total_damage = damage
	dot_setup()
	
func dot_setup() -> void:
	_damage_per_tick = snappedf((total_damage / float(intervals)), 0.01)
	_interval_timeout = snappedf((total_duration / float(intervals)), 0.01)
	
func apply_effect() -> void:
	pass
