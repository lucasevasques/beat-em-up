extends State

@onready var hurtbox_shape: CollisionShape2D = $"../../HurtBox/CollisionShape2D"

func enter() -> void:
	hurtbox_shape.set_deferred("disabled", true)
	bb.animation_player.play("damage")
	bb.animation_player.animation_finished.connect(_on_finished, CONNECT_ONE_SHOT)

func exit() -> void:
	var ap = bb.animation_player
	if ap.animation_finished.is_connected(_on_finished):
		ap.animation_finished.disconnect(_on_finished)

func _on_finished(anim_name: StringName) -> void:
	if anim_name == &"damage":
		exited.emit($"../Idle")
