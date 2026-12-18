class_name PlayerController
extends Node

@export var player: Player


func _ready() -> void:
	# Jalan sebelum Character di setiap physics frame, supaya input tidak telat 1 frame.
	process_physics_priority = -1
	InputContext.context_changed.connect(_on_context_changed)


func _physics_process(_delta: float) -> void:
	if InputContext.is_gameplay():
		character.move_input = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	else:
		character.move_input = Vector2.ZERO   # reset, supaya tidak "jalan sendiri" di belakang menu


func _unhandled_input(event: InputEvent) -> void:
	if not InputContext.is_gameplay():
		return
	for action: StringName in [&"interact", &"attack"]:
		if event.is_action_pressed(action):
			get_viewport().set_input_as_handled()   # handled DULU, baru jalankan aksi
			character.do_action(action)
			return


func _on_context_changed(_context: int) -> void:
	character.move_input = Vector2.ZERO
