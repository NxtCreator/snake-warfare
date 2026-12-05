extends CharacterBody3D

@export var speed := 5.0
@export var turn_speed := 2.5
@export var segment_scene: PackedScene

var alive := true
var pellets_eaten = 0
var segments: Array[Node3D] = []

signal died
signal score_changed(new_score: int)

func _ready() -> void:
	for i in 2:
		_spawn_segment.call_deferred()

func die():
	alive = false
	died.emit()


func _spawn_segment() -> void:
	var leader_node = self if segments.is_empty() else segments[-1]
	var segment = segment_scene.instantiate()
	segment.leader = leader_node
	segment.index = segments.size()
	get_parent().add_child(segment)
	segment.global_position = leader_node.global_position
	segments.append(segment)

func grow():
	var leader_node = self if segments.is_empty() else segments[-1]
	var segment = segment_scene.instantiate()
	
	segment.leader = leader_node
	segment.index = segments.size()
	get_parent().add_child(segment)
	segment.global_position = leader_node.global_position
	segments.append(segment)
	pellets_eaten += 1
	score_changed.emit(pellets_eaten)

func _physics_process(delta: float) -> void:
	if !alive:
		return
	velocity = -global_transform.basis.z * speed
	if Input.is_action_pressed("turn_left"):
		rotate_y(turn_speed * delta)
	elif Input.is_action_pressed("turn_right"):
		rotate_y(-turn_speed * delta)
	move_and_slide()
