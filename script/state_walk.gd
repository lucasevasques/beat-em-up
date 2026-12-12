extends State

@onready var fighter_sprite: Sprite2D = $"../../CollisionShape2D/FighterSprite"
@onready var hurtbox: Area2D = $"../../HurtBox"
@onready var hitbox: Area2D = $"../../HitBox"

var input_direction: Vector2 = Vector2.ZERO



func tick(_delta: float) -> void:
	if bb.is_player:
		input_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")

		if input_direction.length() < 0.1:
			exited.emit($"../Idle")
			return

		if Input.is_action_just_pressed("attack"):
			exited.emit($"../Attack")
			return

		if bb.animation_player.current_animation != "walk":
			bb.animation_player.play("walk")

		if abs(input_direction.x) > 0.1:
			fighter_sprite.flip_h = input_direction.x < 0
			var side := -1 if fighter_sprite.flip_h else 1
			hurtbox.scale.x = side
			hitbox.scale.x = side

		bb.body.velocity = input_direction * bb.body.speed
		bb.body.move_and_slide()
		
	else:
	
		if bb.is_player_available == false:
			return

		var body = bb.body
		body.target_acquired_elapsed += _delta
		if body.target_acquired_elapsed > 1:
			body.nav_agent.target_position = body.player.global_position
			body.target_acquired_elapsed = 0

		var next_position: Vector2 = body.nav_agent.get_next_path_position()
		body.velocity = body.global_position.direction_to(next_position) * 50

		if abs(body.velocity.x) > 0.1:
			fighter_sprite.flip_h = body.velocity.x < 0
			var side := -1 if fighter_sprite.flip_h else 1
			bb.body.hurtbox.scale.x = side
			bb.body.hitbox.scale.x = side
		bb.animation_player.play("walk")
		bb.body.move_and_slide()

		var distance = bb.body.global_position.distance_to(bb.body.player.global_position)
		if distance <= 70:
			body.velocity = Vector2.ZERO
			if body.can_attack:
				exited.emit($"../Attack")
			else:
				exited.emit($"../Idle")
			return
