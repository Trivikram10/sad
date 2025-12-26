extends Area3D

@export var required_color := ColorState.ColorType.RED
@export var ending_scene := ""

func _on_body_entered(body):
	if body.is_in_group("player"):
		if body.current_color == door_color:
			queue_free() # open door


	if ColorState.current_color == required_color or required_color == ColorState.ColorType.WHITE:
		get_tree().change_scene_to_file(ending_scene)
