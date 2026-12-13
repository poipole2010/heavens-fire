extends CharacterBody2D
@onready var player = get_node("/root/Game/Player") # Tracks the player's node
var enemy_health = 3
var base_damage = 5

func _physics_process(delta):
	%Enemy_anim.play("hunting")
	var direction = global_position.direction_to(player.global_position) # Tracks the player's position
	velocity = direction * 100 
	move_and_slide() # Makes the enemy move
func take_damage(base_dmg):
	enemy_health -= base_dmg
	const XPCRYSTAL = preload("res://xp_crystal.tscn")
	var spawn_xp = XPCRYSTAL.instantiate()
	spawn_xp.position = position
	if enemy_health <= 0:
		get_parent().add_child(spawn_xp)
		queue_free()
