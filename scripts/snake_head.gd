extends CharacterBody3D

@export var speed := 5.0
@export var turn_speed := 2.5
var trail := []
var pellets_eaten = 0

func grow():
	pellets_eaten += 1
	print(pellets_eaten)

func _physics_process(delta: float) -> void:
	velocity = -global_transform.basis.z * speed
	if Input.is_action_pressed("turn_left"):
		rotate_y(turn_speed * delta)
	elif Input.is_action_pressed("turn_right"):
		rotate_y(-turn_speed * delta)
	trail.append(global_position)
	if trail.size()  > 100:
		trail.pop_front()
	move_and_slide()
