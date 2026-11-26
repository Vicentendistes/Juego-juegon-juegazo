extends CanvasLayer

func change_scene_to_file(target: String) -> void:
	var scene = get_tree()
	Global.respawn = null
	$AnimationPlayer.play("dissolve")
	await $AnimationPlayer.animation_finished
	var result := scene.change_scene_to_file(target)
	if result != OK:
		push_error("No se pudo abrir %s: %s" % [target, error_string(result)])
	$AnimationPlayer.play_backwards("dissolve")

func reload_current_scene() -> void:
	$AnimationPlayer.play("dissolve")
	await $AnimationPlayer.animation_finished
	if get_tree().reload_current_scene() != OK:
			pass
	$AnimationPlayer.play_backwards("dissolve")
	await $AnimationPlayer.animation_finished
	
