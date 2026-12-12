extends State



func enter() -> void:
	
	#bb.animation_player.play("damage")
	#await bb.animation_player.animation_finished
	#exited.emit($"../Idle")
	print(bb.body.name, " DAMAGE: entrou")
	bb.body.velocity = Vector2.ZERO

	if bb.animation_player.has_animation("damage"):
		bb.animation_player.play("damage")
		await bb.animation_player.animation_finished
	else:
		await get_tree().create_timer(0.3).timeout

	print(bb.body.name, " DAMAGE: terminou")
	exited.emit($"../Idle")
