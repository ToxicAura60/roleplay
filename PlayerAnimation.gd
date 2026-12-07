class_name PlayerAnimation
extends Node2D

@export var _player: Player

@export_group("Animation")
@export_subgroup("Idle")
@export var _idle_down: StringName = &"idle_down"

@export_subgroup("Walk")
@export var _walk_up: StringName = &"walk_up"
@export var _walk_right: StringName = &"walk_right"
@export var _walk_down: StringName = &"walk_down"
@export var _walk_left: StringName = &"walk_left"

@export_group("Speed Threshold")
@export_range(1, 9999, 1, "hide_slider", "suffix:px/s") var _walk_min_speed: int = 10.0

func _ready():
	_player.body.frame_changed.connect(_sync_wearables_to_body)
	_player.body.animation_changed.connect(_sync_wearables_to_body)
	
func play_animation(animation_name: StringName) -> void:
	if _player != null && _player.body != null:
		_player.body.play(animation_name)
#
func _sync_wearables_to_body() -> void:
	var body := _player.body
	var animation := body.animation
	
	for wearable in _player.wearables:
		if wearable == null or wearable == body:
			continue   
		
		var sprite_frames := wearable.sprite_frames
			
		if sprite_frames == null or not sprite_frames.has_animation(animation):
			wearable.visible = false
			continue
		
		if wearable.animation != animation:        # ← samakan animasinya dgn body
			wearable.animation = animation
			
		wearable.frame =  mini(body.frame, sprite_frames.get_frame_count(animation) - 1)

func _direction_from_velocity(velocity: Vector2) -> int:
	if velocity.x != 0 and absf(velocity.x) >= absf(velocity.y):
		return Direction.LEFT if velocity.x < 0 else Direction.RIGHT
	return Direction.UP if velocity.y < 0 else Direction.DOWN
	
func _walk_anim(direction: int) -> StringName:
	match direction:
		Direction.UP: return _walk_up
		Direction.RIGHT: return _walk_right
		Direction.LEFT: return _walk_left
	return _walk_down
	
func _physics_process(_delta: float) -> void:
	if _player.player_movement == null:
		return

	var velocity := _player.player_movement.get_velocity()
	if velocity.length() >= _walk_min_speed:
		play_animation(_walk_anim(_direction_from_velocity(velocity)))
	else:
		play_animation(_idle_down)
