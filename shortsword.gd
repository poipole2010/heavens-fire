extends Node2D
var damage = Stats.damage

func _process(delta):
	look_at(get_global_mouse_position()) # Aims the sword at the mouse pointer location

func _on_sword_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(Stats.damage)
		print(damage)
