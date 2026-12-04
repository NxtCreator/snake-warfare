extends CanvasLayer

@export var head: CharacterBody3D
@export var label: Label

var game_over := false

func _ready() -> void:
	head.died.connect(_on_head_died)
	head.score_changed.connect(_on_score_changed)
	
func _on_head_died() -> void:
	$GameOverLabel.visible = true
	game_over = true
	
func _on_score_changed(score) -> void:
	$ScoreLabel.text = str(score)
	
func _process(_delta: float) -> void:
	if game_over and Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
