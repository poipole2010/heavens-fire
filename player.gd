extends CharacterBody2D
# Base stats
@export var player_speed = 400 # Main speed variable
var base_health = 100.0
var xp = 0
var level = 1

# Upgrades
enum upgrades {DMG_INCREASE, FIREBALL, GUN, SPD_BONUS}

# Stat upgrades
var dmg_increase = 0


signal health_depeleted
signal levelup
signal upgraded

func get_xp(xp_amount):
		xp += xp_amount
func level_up():
	level += 1
	levelup.emit()
func add_upgrade(upgrade, stats):
	if upgrade == upgrades.DMG_INCREASE:
		dmg_increase += stats
func _process(delta):
	var direction = Input.get_vector("move_left","move_right","move_up","move_down") # Tracks the player inputs 
	velocity = direction * player_speed # Variable to make the player move
	move_and_slide() # Allows the player to move
	%Healthbar.value = base_health
	%XPbar.value = xp
	if xp == 100:
		level_up()
	const DAMAGE_RATE = 5.0
	var overlapping_enemies = %Hurtbox.get_overlapping_bodies()
	if overlapping_enemies.size() > 0:
		base_health -= DAMAGE_RATE * overlapping_enemies.size() * delta
		if base_health <= 0.0:
			health_depeleted.emit()


func _on_health_depeleted():
	%Gameover.visible = true
	get_tree().paused = true


func _on_x_pbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("xp_crystals"): # or check area.get("xp_value")
		print("Got xp crystal")
		get_xp(area.xp_value)
		area.queue_free()
