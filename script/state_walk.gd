extends State

@onready var fighter_sprite: Sprite2D = $"../../CollisionShape2D/FighterSprite"
@onready var hurtbox: Area2D = $"../../Hurtbox"
@onready var hitbox: Area2D = $"../../HitBox"

var input_direction: Vector2 = Vector2.ZERO



func tick(_delta: float) -> void:
	if bb.is_player:
		var not_moving: bool = is_equal_approx(input_direction.length(),0)
				
				
		if not_moving:
			bb.animation_player.play("idle")
		elif bb.animation_player.current_animation != "walk":
					bb.animation_player.play("walk")
		
		bb.body.velocity = input_direction * bb.body.speed
		
		if Input.is_action_just_pressed("attack"):
			exited.emit($"../Attack")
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
			hurtbox.scale.x = side
			hitbox.scale.x = side

		var distance = body.global_position.distance_to(body.nav_agent.target_position)
		if distance <= 50:
			body.velocity = Vector2.ZERO
			exited.emit($"../Attack")
			return

		if bb.animation_player.current_animation != "walk":
			bb.animation_player.play("walk")
		body.move_and_slide()
