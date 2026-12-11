extends State



func enter() -> void:
	bb.animation_player.play("idle")

func tick(_delta: float) -> void:
	if bb.is_player:
		if Input.is_action_just_pressed("attack"):
			exited.emit($"../Attack")
		elif Input.get_vector("move_left","move_right","move_up","move_down").length()> 0.1:
			exited.emit($"../Walk")
	else:
		if bb.body.target_acquired_elapsed > 1:
			bb.body.nav_agent.target_position = bb.body.player.global_position
			bb.body.target_acquired_elapsed = 0
			exited.emit($"../Attack")
		else:
			var distance = bb.body.global_position.distance_to(bb.body.nav_agent.target_position)
			if distance <= 50:
				exited.emit($"../Attack")
			else:
				exited.emit($"../Walk")
