class_name PlayerMovement
extends Node2D

@export var _body: Player

func get_velocity() -> Vector2:
	return _body.velocity
