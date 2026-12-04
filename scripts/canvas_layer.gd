extends CanvasLayer

@export var head: CharacterBody3D
@export var label: Label

var game_over := false

func _ready() -> void:
	head.died.connect(_on_head_died)
	
func _on_head_died() -> void:
	label.visible = true
	game_over = true
	
func _process(_delta: float) -> void:
	if game_over and Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
