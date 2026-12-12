class_name Player
extends CharacterBody2D


signal died

@export var speed: float = 300

var input_direction: Vector2 = Vector2.ZERO

@onready var hurtbox_shape: CollisionShape2D = $HurtBox/CollisionShape2D
@onready var hurtbox: Area2D = $HurtBox
@onready var hitbox: Area2D = $HitBox
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var fighter_sprite: Sprite2D = $CollisionShape2D/FighterSprite

@onready var state_machine: StateMachine = $StateMachine


func _ready() -> void:
	EventBus.player_requested.connect(_on_player_requested)
	hurtbox_shape.disabled = true
	

func _on_player_requested(enemy: Enemy) -> void:
	enemy.player = self



func _on_hurtbox_area_entered(area: Area2D) -> void:
	EventBus.attacked.emit(self, area, 100)



func hit_feedback() -> void:
	var tween: Tween = create_tween()
	tween.set_parallel(true)
	tween.set_loops(3)
	tween.tween_property(self, "modulate", Color.WHITE, 0.2).from(Color(0.0, 0.0, 0.0, 0.0))
	tween.set_loops(1)
	tween.tween_property(self, "scale:y", scale.y, 0.2).from(scale.y * 1.2)
	tween.tween_property(self, "scale:y", 1, 0.2)


func _on_damage_taken() -> void:
	hit_feedback()
	state_machine.change_state($StateMachine/Damage)


func _on_entity_died() -> void:
	state_machine.change_state($StateMachine/Death)
	

func dead_feedback() -> void:
	var tween: Tween = create_tween()
	tween.set_loops(5)
	tween.tween_property(self, "modulate",Color.WHITE,0.2).from(Color(0.0, 0.0, 0.0, 0.0))
