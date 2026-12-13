extends Node2D

func spawn_enemies():
	var level1_enemy = preload("uid://d2v52mqs1cg7a").instantiate()
	%PathFollow2D.progress_ratio = randf()
	level1_enemy.global_position = %PathFollow2D.global_position
	add_child(level1_enemy)

func _ready():
	%Soundtrack.play()

func _on_timer_timeout() -> void:
	spawn_enemies()
