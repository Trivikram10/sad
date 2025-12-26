extends Area3D

@export var shard_color := ColorState.ColorType.RED

func _on_body_entered(body):
	if body.is_in_group("player"):
		body.collect_shard(shard_color)
		queue_free()

	ColorState.set_color(shard_color)
	queue_free()
