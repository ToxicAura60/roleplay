class_name Player
extends CharacterBody2D

var player_id: int = 1
@export var body: AnimatedSprite2D
@export var wearables: Array[AnimatedSprite2D]
@export var player_movement: PlayerMovement
@export var _feet_area: Area2D

func _ready() -> void:
	PlayerRegistry.register(self)
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		_interact()
		get_viewport().set_input_as_handled()
		return
		
	if not (event.is_action("move_left") or event.is_action("move_right")
		or event.is_action("move_up") or event.is_action("move_down")):
		return

	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")

	if direction == Vector2.ZERO:
		player_movement.stop()
	else:
		player_movement.walk(direction)
		
func _interact() -> void:
	for area in _feet_area.get_overlapping_areas():
		if area is Interaction:
			area.interact()
			return
		
