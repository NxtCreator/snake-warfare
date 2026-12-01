extends CharacterBody3D

@export var speed := 1.0
@export var turn_speed := 2.0
var trail := []

func _physics_process(delta: float) -> void:
	velocity = -global_transform.basis.z * speed
	if Input.is_action_pressed("turn_left"):
		rotate_y(turn_speed * delta)
	elif Input.is_action_pressed("turn_right"):
		rotate_y(-turn_speed * delta)
	trail.append(global_position)
	if trail.size()  > 100:
		trail.pop_front()
	print(trail.size())
	move_and_slide()
