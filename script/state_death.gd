extends State


func enter() -> void:
	if bb.is_player:
		var player: Player = bb.body as Player
		bb.animation_player.play("death")
		await bb.animation_player.animation_finished
		EventBus.player_died.emit()
	else:
		bb.animation_player.stop()
		bb.animation_player.play("death")
	
		var tween: Tween = create_tween()
	
		#tween.set_parallel(true)
		#tween.tween_property(self, "scale", Vector2.ZERO, 1.0)
		#tween.tween_property(self, "modulate:a", 0.0, 1.0)
			
		bb.body.dead_feedback()
		await bb.animation_player.animation_finished
		bb.body.queue_free()
	
