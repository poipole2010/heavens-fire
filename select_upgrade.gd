extends Control

@onready var upgrade_selector = $HBoxContainer

var card
signal send_upgrade
signal hide_upgrade_menu

func _ready():
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	for node in upgrade_selector.get_children():
		node.card_chosen.connect(_quit)

func _input(event):
	var mouse_pos = get_global_mouse_position()
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			for node in upgrade_selector.get_children():
				if node.get_global_rect().has_point(mouse_pos):
					node.add_upgrade()
					print("upgrade applied")
					_quit()

func _quit():
	get_tree().paused = false
	hide_upgrade_menu.emit()
