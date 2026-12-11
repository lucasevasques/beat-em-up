extends State



func enter() -> void:
	
	bb.animation_player.play("damage")
	await bb.animation_player.animation_finished
	exited.emit($"../Idle")
