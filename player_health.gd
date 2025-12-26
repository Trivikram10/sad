extends Node

@export var max_health := 100
var current_health := max_health

func take_damage(amount: int):
	current_health -= amount
	print("Player Health:", current_health)
	if current_health <= 0:
		die()

func die():
	print("Player Died")
	# For now, just reload the scene
	get_tree().reload_current_scene()
