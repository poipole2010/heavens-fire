extends Area2D
@export var xp_value := 1
func _process(delta: float) -> void:
	add_to_group("xp_crystals", true)
