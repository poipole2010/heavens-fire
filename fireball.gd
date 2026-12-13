extends Area2D

@onready var player = $".."
var radius = 200
var speed = 400
var angle = 0
var has_fireball = Stats.new()

func _physics_process(delta: float) -> void:
	angle += delta * speed * 1
	position = Vector2(radius * cos(angle), radius * sin(angle))

func _process(delta: float) -> void:

		_physics_process(delta)
