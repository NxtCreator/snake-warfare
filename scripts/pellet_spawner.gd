extends Node3D

@export var pellet_scene: PackedScene
@export var max_pellets = 4
@export var spawn_half_size := 28.0
@export var min_distance := 1.5
@export var max_attempts := 10


func _on_timer_timeout() -> void:
	if get_tree().get_nodes_in_group("pellets").size() >= max_pellets:
		return
	for i in range(max_attempts):
		var pos := Vector3(
			randf_range(-spawn_half_size, spawn_half_size), 0.15,
			randf_range(-spawn_half_size, spawn_half_size))
		if _is_free(pos):
			var pellet = pellet_scene.instantiate()
			get_parent().add_child(pellet)
			pellet.global_position = pos
			return

func _is_free(pos: Vector3) -> bool:
	for group in ["obstacles", "snake"]:
		for node in get_tree().get_nodes_in_group(group):
			var flat := Vector2(node.global_position.x - pos.x, node.global_position.z - pos.z)
			if flat.length() < min_distance:
				return false
	return true
