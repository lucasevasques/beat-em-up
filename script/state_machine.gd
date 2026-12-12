class_name StateMachine
extends Node

@export var current_state: State


func _ready() -> void:
	print(get_parent().name, " StateMachine iniciou com: ", current_state)
	enter(current_state)
	
	
func enter(new_state: State) -> void:
	new_state.enter()
	new_state.exited.connect(_on_state_changed, CONNECT_ONE_SHOT)


func _physics_process(_delta: float) -> void:
	if current_state:
		current_state.tick(_delta)
		

func _on_state_changed(new_state: State) -> void:
	print(get_parent().name, " -> ", new_state.name)
	current_state = new_state
	new_state.exited.connect(_on_state_changed, CONNECT_ONE_SHOT)
	new_state.enter()
	

func change_state(new_state: State) -> void:
	print(get_parent().name, " -> ", new_state.name)
	current_state.exit()
	current_state = new_state
	current_state.enter()
