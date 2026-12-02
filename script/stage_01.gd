extends Node2D

signal move_requested

func _ready() -> void:
	move_requested.emit()
