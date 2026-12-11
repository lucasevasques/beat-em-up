class_name State
extends Node


signal entered
signal ticked
signal exited

@export var bb:Blackboard

func enter() -> void:
	pass
	
	
func tick(_delta: float) -> void:
	ticked.emit()
	

func exit() -> void:
	pass
