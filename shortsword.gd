extends Node2D

func _process(delta):
	look_at(get_global_mouse_position())


func _on_sword_area_entered(area: Area2D) -> void:
	pass
