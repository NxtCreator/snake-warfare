extends Node3D

@export var head: CharacterBody3D
@export var N: int

func _physics_process(_delta: float) -> void:
	if head.trail.size() > N:
		global_position = head.trail[-N]
