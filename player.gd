extends CharacterBody2D
# Base stats
var xp = 0
var level = 1
var base_health = 100.0
# Upgrades

# Stat upgrades
var stats = Stats

signal health_depeleted
signal levelup

func get_xp(xp_amount):
		xp += xp_amount

func level_up():
	level += 1
	xp = 0
	get_tree().paused = true
	%Upgrade_ui.visible = true


func _process(delta):
	var direction = Input.get_vector("move_left","move_right","move_up","move_down") # Tracks the player inputs 
	velocity = direction * stats.base_speed # Variable to make the player move
	move_and_slide() # Allows the player to move
	%Healthbar.value = base_health
	%XPbar.value = xp
	%Levelpopup.text = str(level)
	if xp >= 100:
		level_up()
	var newstats = stats.get_player_stats()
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


func _on_select_upgrade_hide_upgrade_menu() -> void:
	get_tree().paused = false
	%Upgrade_ui.visible = false
