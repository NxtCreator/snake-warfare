extends Camera3D

@export var target: Node3D
@export var offset: Vector3


func _process(delta: float) -> void:
	global_position = global_position.lerp(target.global_position + offset, 5.0 * delta)
