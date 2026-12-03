extends Node3D

@export var pellet_scene: PackedScene
@export var max_pellets = 4
@export var spawn_half_size := 28.0


func _on_timer_timeout() -> void:
	if get_tree().get_nodes_in_group("pellets").size() < max_pellets:
		var pellet = pellet_scene.instantiate()
		get_parent().add_child(pellet)
		pellet.global_position = Vector3(randf_range(-spawn_half_size, spawn_half_size), 0.15, randf_range(-spawn_half_size, spawn_half_size))
