extends State


func enter() -> void:
	bb.animation_player.play("idle")

func tick(_delta: float) -> void:
	if Input.is_action_just_pressed("attack"):
		exited.emit($"../Attack")
	if Input.get_vector("move_left","move_right","move_up","move_down").length()> 0.1:
		exited.emit($"../Walk")
