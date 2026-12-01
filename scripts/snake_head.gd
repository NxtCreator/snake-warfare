extends CharacterBody3D

@export var speed := 10.0

func _physics_process(_delta: float) -> void:
	velocity = -global_transform.basis.z * speed
	move_and_slide()
	print(global_transform.basis.z)
