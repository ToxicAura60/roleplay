extends Node2D

@export var _interaction: Interaction
@export var _sprite: AnimatedSprite2D
@export var _shower: AnimatedSprite2D
@export var _sound: AudioStreamPlayer2D

var _is_on: bool = false
var _tween: Tween

func _ready() -> void:
	_interaction.started.connect(_on_interaction_started)
	_shower.animation_finished.connect(_on_animation_finished)

func _on_interaction_started() -> void:
	if _is_on:
		_turn_off()
	else:
		_turn_on()

func _turn_on() -> void:
	_is_on = true
	_sprite.play("start")
	_shower.play("start")
	if _tween:
		_tween.kill()
	_sound.volume_db = 0.0
	_sound.play()

func _turn_off() -> void:
	_is_on = false
	_sprite.play("stop")
	_shower.play("stop")
	_tween = create_tween()
	_tween.tween_property(_sound, "volume_db", -40.0, 0.5)
	_tween.tween_callback(_sound.stop)

func _on_animation_finished() -> void:
	if _is_on and _shower.animation == "start":
		_shower.play("loop")
