extends State


func enter() -> void:
	if bb.is_player:
		bb.animation_player.play("death")
		await bb.animation_player.animation_finished
		EventBus.player_died.emit()
	else:
		bb.animation_player.stop()
		bb.animation_player.play("death")
	
		
		bb.body.dead_feedback()
		await bb.animation_player.animation_finished
		bb.body.queue_free()
	
