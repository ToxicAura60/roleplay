extends Node2D

@export var _sprite: AnimatedSprite2D
@export var _interaction: Interaction

func _ready():
	_interaction.started.connect(_on_interaction_started)
	_sprite.animation_finished.connect(_on_animation_finished)
	
func _on_interaction_started():
	_sprite.play("default")
	_interaction.disable()
	
func _on_animation_finished():
	_interaction.enable()
	
	
