extends Node2D

@export_file("*.tscn") var target_scene: String

@onready var door_sprite: AnimatedSprite2D = $DoorSprite
@onready var arrow: AnimatedSprite2D = $Arrow
@onready var detect_area: Area2D = $DetectArea
@onready var trigger_area: Area2D = $TriggerArea

var is_open := false
var is_changing := false

func _ready():
	# Pintu mulai tertutup
	door_sprite.animation = "open"
	door_sprite.frame = 0
	door_sprite.stop()

	# Panah mulai tersembunyi
	arrow.hide()
	arrow.stop()

	detect_area.body_entered.connect(_on_detect_entered)
	detect_area.body_exited.connect(_on_detect_exited)
	trigger_area.body_entered.connect(_on_trigger_entered)
	door_sprite.animation_finished.connect(_on_door_animation_finished)

func _on_detect_entered(body):
	if body is Player:
		door_sprite.play("open")
		arrow.show()
		arrow.play("default")

func _on_detect_exited(body):
	if body is Player:
		is_open = false
		door_sprite.play_backwards("open")
		arrow.hide()
		arrow.stop()

func _on_door_animation_finished():
	var last_frame = door_sprite.sprite_frames.get_frame_count("open") - 1
	is_open = door_sprite.frame == last_frame

func _on_trigger_entered(body):
	if body is Player and is_open and not is_changing:
		is_changing = true
		get_tree().call_deferred("change_scene_to_file", target_scene)
