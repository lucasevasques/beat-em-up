class_name Player
extends CharacterBody2D


signal died

@export var speed: float = 300

var input_direction: Vector2 = Vector2.ZERO

@onready var hurtbox_shape: CollisionShape2D = $HurtBox/CollisionShape2D
@onready var hurtbox: Area2D = $HurtBox
@onready var hitbox: Area2D = $HitBox
@onready var hitbox_shape: CollisionShape2D = $HitBox/CollisionShape2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var fighter_sprite: Sprite2D = $CollisionShape2D/FighterSprite

@onready var state_machine: StateMachine = $StateMachine
var invincible_time: float = 3.0

func _ready() -> void:
	EventBus.player_requested.connect(_on_player_requested)
	hurtbox_shape.disabled = true
	

func _on_player_requested(enemy: Enemy) -> void:
	enemy.player = self



func _on_hurtbox_area_entered(area: Area2D) -> void:
	EventBus.attacked.emit(self, area, 100)



func hit_feedback() -> void:
	var tween: Tween = create_tween()
	tween.set_loops(int(invincible_time / 0.2))
	tween.tween_property(self, "modulate:a", 0.2, 0.1)
	tween.tween_property(self, "modulate:a", 1.0, 0.1)

func _on_damage_taken() -> void:
	hit_feedback()
	state_machine.change_state($StateMachine/Damage)
	_invincible()

func _on_entity_died() -> void:
	state_machine.change_state($StateMachine/Death)
	

func dead_feedback() -> void:
	var tween: Tween = create_tween()
	tween.set_loops(5)
	tween.tween_property(self, "modulate",Color.WHITE,0.2).from(Color(0.0, 0.0, 0.0, 0.0))


func _invincible() -> void:
	hitbox_shape.set_deferred("disabled", true)
	await get_tree().create_timer(invincible_time).timeout
	if state_machine.current_state.name == "Death":
		return
	hitbox_shape.disabled = false 
