extends Node

func fatal(message: String) -> void:
	push_error(message)
	get_tree().paused = true
	get_tree().quit(1)
