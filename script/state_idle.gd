extends State



func enter() -> void:
	print(bb.body.name, " IDLE enter")
	bb.animation_player.play("idle")
	print(bb.body.name, " IDLE tocando: ", bb.animation_player.current_animation)

func tick(_delta: float) -> void:
	if bb.is_player:
		if Input.is_action_just_pressed("attack"):
			exited.emit($"../Attack")
		elif Input.get_vector("move_left","move_right","move_up","move_down").length()> 0.1:
			exited.emit($"../Walk")
	else:
		if bb.is_player_available == false:
			return

		var distance = bb.body.global_position.distance_to(bb.body.player.global_position)
		if distance <= 70:
			if bb.body.can_attack:
				exited.emit($"../Attack")
		else:
			exited.emit($"../Walk")
