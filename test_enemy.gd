extends CharacterBody2D
@onready var player = get_node("/root/Game/Player") # Tracks the player's node
var enemy_health = 3
var base_damage = 5
func _physics_process(delta):
	var direction = global_position.direction_to(player.global_position) # Tracks the player's position
	velocity = direction * 100 
	move_and_slide() # Makes the enemy move

func take_damage(base_dmg):
	enemy_health -= base_dmg
	
	if enemy_health <= 0:
		queue_free()
