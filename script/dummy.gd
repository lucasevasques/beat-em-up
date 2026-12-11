class_name Enemy
extends CharacterBody2D

enum State {IDLE, WALK, ATTACK, DEATH}

@onready var hurtbox_shape: CollisionShape2D = $HurtBox/CollisionShape2D
@export var stop_distance: float = 50.0

@onready var nav_agent: NavigationAgent2D = $NavigationAgent2D
@onready var icon: Sprite2D = $CollisionShape2D/FighterSprite
@onready var hitbox: Area2D = $HitBox
@onready var hurtbox: Area2D = $HurtBox
@onready var sfx_hit: AudioStreamPlayer2D = $SFXHit
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var state_machine: StateMachine = $StateMachine

var player: CharacterBody2D
var is_player_available: bool = false

@export var target_acquired_elapsed: float = 0



func _ready() -> void:
	await  get_tree().physics_frame
	EventBus.player_requested.emit(self)
	is_player_available = true

func attack() -> void:
	hurtbox_shape.disabled
	await get_tree().create_timer(0.2).timeout
	
	
func _on_hurtbox_area_entered(area: Area2D) -> void:
	EventBus.attacked.emit(self, area, 10)
	


func _on_entity_died() -> void:
	state_machine.change_state($StateMachine/Death)
	
func hit_feedback() -> void:
	sfx_hit.play()
	var tween: Tween = create_tween()
	tween.set_parallel(true)
	tween.set_loops(3)
	tween.tween_property(self, "modulate", Color.WHITE, 0.2).from(Color(0.0, 0.0, 0.0, 0.0))
	tween.set_loops(1)
	tween.tween_property(self, "scale:y", scale.y, 0.2).from(scale.y * 1.2)
	
func dead_feedback() -> void:
	var tween: Tween = create_tween()
	tween.set_loops(5)
	tween.tween_property(self, "modulate",Color.WHITE,0.2).from(Color(0.0, 0.0, 0.0, 0.0))


func change_state(state: State) -> void:
	print("current: ", current_state, " new state: ", state)
	match state:
		State.IDLE:
			current_state = State.IDLE
			animation_player.play("idle")
		State.WALK:
			current_state = State.WALK
			animation_player.play("walk")
		State.ATTACK:
			current_state = State.ATTACK
			animation_player.play("attack")
			await animation_player.animation_finished
			current_state = State.IDLE
			animation_player.play("idle")
		State.DEATH:
			current_state = State.DEATH
			animation_player.stop()
			animation_player.play("death")
	
			var tween: Tween = create_tween()
	
			#tween.set_parallel(true)
			#tween.tween_property(self, "scale", Vector2.ZERO, 1.0)
			#tween.tween_property(self, "modulate:a", 0.0, 1.0)
			
			dead_feedback()
			await animation_player.animation_finished
			queue_free()


func _on_damage_taken() -> void:
	hit_feedback()
