extends Node2D

@onready var particles = $GPUParticles2D
@onready var tileset_snow = $TilesetSnow
@onready var area = $Area2D
@onready var tileset_snow_2 = $TilesetSnow2

func _ready():
	area.connect("body_entered", Callable(self, "_on_body_entered"))
	if global_position in Data.current_colection:
		tileset_snow.hide()
		tileset_snow_2.show()
		area.disconnect("body_entered", Callable(self, "_on_body_entered"))
	

func _on_body_entered(node):
	if node.is_in_group("Player") or node.is_in_group("imantado"):
		tileset_snow.hide()
		tileset_snow_2.show()
		particles.emitting = true
		area.disconnect("body_entered", Callable(self, "_on_body_entered"))
		Data.current_colection.append(global_position)
