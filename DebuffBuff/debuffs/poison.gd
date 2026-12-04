class_name PoisonDebuff
extends Resource

var target: Entity
var duration: float

func _ready() -> void:
	pass
	
func setup(apply_target: Entity, debuff_duration: float) -> void:
	target = apply_target
	duration = debuff_duration
	
func apply_effect() -> void:
	pass
