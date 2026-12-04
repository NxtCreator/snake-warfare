extends Node3D

@export var leader: Node3D
@export var spacing := 0.6
var index := 0

func _physics_process(_delta: float) -> void:
	var to_leader := leader.global_position - global_position
	var distance := to_leader.length()
	if distance > spacing:
		global_position += to_leader.normalized() * (distance - spacing)
	if distance > 0.001:
		look_at(leader.global_position, Vector3.UP)
