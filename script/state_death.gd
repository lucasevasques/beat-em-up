extends State





func enter() -> void:
	var player: Player = bb.body as Player
	bb.animation_player.play("death")
	await bb.animation_player.animation_finished
	EventBus.player_died.emit()
	
