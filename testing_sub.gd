extends SubViewport

@export var marker: Marker2D
@export var cam: Camera2D

func _ready() -> void:
	cam.global_position = marker.global_position
	world_2d = get_tree().root.world_2d
