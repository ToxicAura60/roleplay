class_name Interaction
extends Area2D

signal player_entered()
signal player_exited()
signal start_requested()
signal end_requested()
signal started()
signal focused()
signal unfocused()

@export var _icon: Sprite2D

@export var instant: bool = true

var _focused: bool = false
var _disabled: bool = false


func _ready():
	if _icon:
		_icon.visible = false
	
	InteractionManager.register(self)
	InteractionManager.focused_interaction_changed.connect(_on_focused_interaction_changed)
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	
func _on_focused_interaction_changed(interaction: Interaction) -> void:
	if interaction == self and not _disabled:
		_focused = true
		focused.emit()
		if _icon != null:
			_icon.visible = true
	elif _focused:
		_focused = false
		unfocused.emit()
		if _icon != null:
			_icon.visible = false
	
func _on_body_entered(body: Node2D) -> void:
	if _disabled:
		return
	if body == PlayerRegistry.get_local_player():
		player_entered.emit()

func _on_body_exited(body: Node2D) -> void:
	if body == PlayerRegistry.get_local_player():
		player_exited.emit()

func interact() -> void:
	if _focused and not _disabled:
		start_requested.emit()

func notify_started() -> void:
	started.emit()
	
func disable():
	_disabled = true
	end_requested.emit()
	player_exited.emit()

func enable():
	if not _disabled:
		return
	_disabled = false
	var player := PlayerRegistry.get_local_player()
	if player != null and overlaps_body(player):
		player_entered.emit()
