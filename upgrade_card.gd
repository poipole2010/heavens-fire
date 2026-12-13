extends Panel

signal card_chosen
var stats = Stats
@export var upgrade: Stats.upgrades
@export var upgrade_lvl: int
@export var card: CompressedTexture2D

func _ready():
	$Level.text = str(upgrade_lvl)
	$VBoxContainer/MarginContainer/TextureRect.texture = card

func add_upgrade():
	print("upgrade chosen")
	stats.add_upgrade(upgrade)
	print(stats.dmg_increase)
	upgrade_lvl += 1
	print(upgrade)
	
