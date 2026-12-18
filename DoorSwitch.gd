extends Node2D

@export var _interaction: Interaction
@export var _doors: Array[Door] = []

var _open := false

func _ready() -> void:
	if _interaction:
		_interaction.started.connect(_on_interaction_started)

func _on_interaction_started() -> void:
	for door in _doors:
		if door.is_animating():
			return

	_open = !_open
	for door in _doors:
		if _open:
			door.open()
		else:
			door.close()
