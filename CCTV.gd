extends Node2D

@onready var grid: GridContainer = $CanvasLayer/GridContainer

func _ready() -> void:
	var screens := grid.get_children()
	for i in screens.size():
		var svp: SubViewport = screens[i].get_child(0)
		var cam: Camera2D = svp.get_child(0)

		svp.world_2d = get_viewport().world_2d   # WAJIB: pakai dunia yang sama
		cam.enabled = true# atur seberapa luas area yang terlihat
