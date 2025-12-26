extends Area3D

@export var enemy_color := ColorState.ColorType.RED

func _on_body_entered(body):
	if not body.is_in_group("player"):
		return

	if ColorState.current_color == enemy_color:
		queue_free()
	else:
		print("Chromatic Burst!")
		
