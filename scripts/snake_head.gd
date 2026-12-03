extends CharacterBody3D

@export var speed := 5.0
@export var turn_speed := 2.5
@export var segment_scene: PackedScene

var alive := true
var pellets_eaten = 0
var segments: Array[Node3D] = []

func die():
	alive = false
	print("Dead")

func grow():
	var leader_node = self if segments.is_empty() else segments[-1]
	var segment = segment_scene.instantiate()
	segment.leader = leader_node
	get_parent().add_child(segment)
	segment.global_position = leader_node.global_position
	segments.append(segment)
	pellets_eaten += 1
	print(pellets_eaten)

func _physics_process(delta: float) -> void:
	if !alive:
		return
	velocity = -global_transform.basis.z * speed
	if Input.is_action_pressed("turn_left"):
		rotate_y(turn_speed * delta)
	elif Input.is_action_pressed("turn_right"):
		rotate_y(-turn_speed * delta)
	move_and_slide()
