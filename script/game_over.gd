extends Control

@export var scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	EventBus.player_died.connect(_on_player_died)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/stage_01.tscn")


func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_player_died() -> void:
	show()
