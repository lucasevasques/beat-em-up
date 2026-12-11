extends State

var input_direction: Vector2 = Vector2.ZERO



func tick(_delta: float) -> void:
	var not_moving: bool = is_equal_approx(input_direction.length(),0)
			
			
	if not_moving:
		bb.animation_player.play("idle")
	elif bb.animation_player.current_animation != "walk":
				bb.animation_player.play("walk")
	
	bb.body.velocity = input_direction * bb.body.speed
	
	if Input.is_action_just_pressed("attack"):
		exited.emit($"../Attack")
	bb.body.move_and_slide()
