extends Node

var base_speed = 400
var base_damage = 1.0

signal upgrade_chosen

enum upgrades {DMG_INCREASE, GUN, SPD_BONUS}

var dmg_increase = 1
var gun = false
var shots = 1
var speed_bonus = 0

var damage = base_damage * dmg_increase

func add_upgrade(upgrade):
	if upgrade == 0:
		dmg_increase += 1
		print("increased damage ", dmg_increase)
	elif upgrade == 3:
		speed_bonus += 50
		print("increased speed")
		
func get_player_stats():
	return {	 
		"Damage_increase": dmg_increase,
		"Gun": gun,
		"Speed_bonus": speed_bonus,
		"Damage": damage
	}
