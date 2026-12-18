extends CanvasLayer

@export var camera: Camera2D
@export var marker: Marker2D
@export var svp: SubViewport

func _ready() -> void:
	svp.world_2d = get_viewport().world_2d
	camera.global_position = marker.global_position
