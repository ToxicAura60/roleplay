extends Node2D

@export var sprite: AnimatedSprite2D
@export var player_detection: PlayerDetection

func _ready() -> void:
	
	player_detection.player_entered.connect(_on_player_entered)
	
func _on_player_entered(_player: Player) -> void:
	sprite.play("default")
	
