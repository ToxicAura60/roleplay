extends Node

signal focused_interaction_changed(interaction: Interaction)

var _focused_interaction: Interaction = null
var _active_interaction: Interaction = null
var _interactions_in_range: Array[Interaction]

func register(interaction: Interaction) -> void:
	interaction.player_entered.connect(_on_player_entered.bind(interaction))
	interaction.player_exited.connect(_on_player_exited.bind(interaction))
	interaction.start_requested.connect(_on_start_requested.bind(interaction))
	interaction.end_requested.connect(_on_end_requested.bind(interaction))
	interaction.tree_exiting.connect(_on_interaction_tree_exiting.bind(interaction))

func _physics_process(_delta: float) -> void:
	if _active_interaction == null and _interactions_in_range.size() > 1:
		_update_focused_interaction()
		
func _on_start_requested(interaction: Interaction) -> void:
	if _active_interaction != null:
		return
	if interaction != _focused_interaction:
		return

	if not interaction.instant:
		_active_interaction = interaction
	interaction.notify_started()
	if not interaction.instant:
		_update_focused_interaction()
	
func _on_end_requested(interaction: Interaction) -> void:
	if interaction != _active_interaction:
		return
	_active_interaction = null
	_update_focused_interaction()
	
func _on_player_entered(interaction: Interaction) -> void:
	if interaction not in _interactions_in_range:
		_interactions_in_range.append(interaction)
	_update_focused_interaction()
	
func _on_player_exited(interaction: Interaction) -> void:
	_interactions_in_range.erase(interaction)
	_update_focused_interaction()
	
func _on_interaction_tree_exiting(interaction: Interaction) -> void:
	_interactions_in_range.erase(interaction)
	if interaction == _active_interaction:
		_active_interaction = null
	_update_focused_interaction()

func _update_focused_interaction() -> void:
	var new_focused_interaction: Interaction = null
	if _active_interaction == null:
		new_focused_interaction = get_closest_interaction_to_local_character()
	if new_focused_interaction == _focused_interaction:
		return
	_focused_interaction = new_focused_interaction
	focused_interaction_changed.emit(new_focused_interaction)
	
func get_closest_interaction_to_local_character() -> Interaction:
	if _interactions_in_range.is_empty():
		return null
	if _interactions_in_range.size() == 1:
		return _interactions_in_range[0]
		
	var local_character = PlayerRegistry.get_local_player()
	if local_character == null:
		return null

	var closest: Interaction = null
	var closest_distance := INF

	for interaction in _interactions_in_range:
		var distance = local_character.global_position.distance_squared_to(interaction.global_position)
		if distance < closest_distance:
			closest_distance = distance
			closest = interaction

	return closest
