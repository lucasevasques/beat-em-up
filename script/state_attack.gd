extends State

@onready var fighter_sprite: Sprite2D = $"../../CollisionShape2D/FighterSprite"
@onready var hurtbox: Area2D = $"../../HurtBox"
@onready var collision_shape_2d: CollisionShape2D = $"../../HurtBox/CollisionShape2D"
@onready var hitbox: Area2D = $"../../HitBox"
@onready var collision_shape: CollisionShape2D = $"../../HitBox/CollisionShape2D"


func enter() -> void:
	print(bb.body.name, " ATTACK: entrou")

	if bb.is_player:
		if abs(bb.body.velocity.x) > 0.1:
			fighter_sprite.flip_h = bb.body.velocity.x < 0
			
			if fighter_sprite.flip_h == true:
				hurtbox.scale.x = -1
				hitbox.scale.x = -1
			else :
				hurtbox.scale.x = 1
				hitbox.scale.x = 1
				
		bb.body.velocity = Vector2.ZERO
		bb.animation_player.play("attack")
		await bb.animation_player.animation_finished
		exited.emit($"../Idle")
	else:
		
		bb.body.can_attack = false

		if abs(bb.body.velocity.x) > 0.1:
			bb.body.icon.flip_h = bb.body.velocity.x < 0
			if bb.body.icon.flip_h == true:
				hurtbox.scale.x = -1
				hitbox.scale.x = -1
			else :
				hurtbox.scale.x = 1
				hitbox.scale.x = 1

		bb.body.velocity = Vector2.ZERO
		bb.animation_player.play("attack")
		await bb.animation_player.animation_finished
		exited.emit($"../Idle")

		await get_tree().create_timer(1.0).timeout
		bb.body.can_attack = true
