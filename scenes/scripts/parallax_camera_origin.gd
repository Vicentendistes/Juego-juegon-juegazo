extends ParallaxBackground

var previous_center := Vector2.ZERO

func _ready() -> void:
	get_viewport().size_changed.connect(_update_camera_origin)
	_update_camera_origin()

func _update_camera_origin() -> void:
	# Godot 3 applied camera scroll around the viewport center for each layer.
	var center := get_viewport().get_visible_rect().size * 0.5
	for child in get_children():
		if child is ParallaxLayer:
			child.motion_offset += (center - previous_center) * (Vector2.ONE - child.motion_scale)
	previous_center = center
