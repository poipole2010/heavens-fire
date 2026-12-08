extends CharacterBody2D

@export var player_speed = 400 

func _process(delta):
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	velocity = direction * player_speed
	move_and_slide()
