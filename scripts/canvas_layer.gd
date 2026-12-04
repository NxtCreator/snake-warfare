extends CanvasLayer

@export var head: CharacterBody3D
@export var label: Label

func _ready() -> void:
	head.died.connect(_on_head_died)
	
func _on_head_died() -> void:
	label.visible = true
