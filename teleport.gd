extends Area3D

@export var target_scene := ""

func _on_body_entered(body):
	if not body.is_in_group("player"):
		return

	get_tree().change_scene_to_file(target_scene)
