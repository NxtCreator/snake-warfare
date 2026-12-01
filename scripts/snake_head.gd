extends CharacterBody3D

@export var speed := 10

func _physics_process(delta: float) -> void:
	velocity.z = -speed
	move_and_slide()
