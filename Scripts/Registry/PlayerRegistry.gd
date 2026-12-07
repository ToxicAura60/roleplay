extends Node

var _players: Dictionary[int, Player] = {}

func register(player: Player) -> void:
	_players[player.player_id] = player
	
func unregister(player_id: int) -> void:
	_players.erase(player_id)

func get_player(player_id: int) -> Player:
	return _players.get(player_id)

func has_player(player_id: int) -> bool:
	return _players.has(player_id)
	
func get_local_player() -> Player:
	return _players[multiplayer.get_unique_id()]
