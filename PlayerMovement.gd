class_name PlayerMovement
extends Node2D

@export var _body: CharacterBody2D
@export var _walk_speed: float = 100

var _can_move: bool = true
var _speed: float = 0
var _direction: Vector2 = Vector2.ZERO

func get_velocity() -> Vector2:
	return _body.velocity

func walk(direction: Vector2) -> void:
	_direction = direction
	_speed = _walk_speed

func stop() -> void:
	_speed = 0
	_direction = Vector2.ZERO
	
func _physics_process(_delta: float) -> void:
	if not _can_move:
		return

	_body.velocity = _direction * _speed
	_body.move_and_slide()
