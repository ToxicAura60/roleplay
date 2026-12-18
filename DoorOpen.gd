class_name Door
extends Node2D

@export var _door_sprite: AnimatedSprite2D
@export var _open_animation: StringName
@export var _close_animation: StringName
@export var _collision: Array[CollisionShape2D]

signal opened
signal closed

func is_animating():
	return _door_sprite.is_playing()
	
func open() -> void:
	if is_animating():
		return
	for collision in _collision:
		collision.set_deferred("disabled", true)
	_door_sprite.play(_open_animation)
	await _door_sprite.animation_finished
	opened.emit()
	
func close() -> void:
	if is_animating():
		return
	for collision in _collision:
		collision.set_deferred("disabled", false)
	_door_sprite.play(_close_animation)
	await _door_sprite.animation_finished
	closed.emit()
