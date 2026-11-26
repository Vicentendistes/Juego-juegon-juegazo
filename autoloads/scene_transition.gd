extends CanvasLayer

func change_scene_to_file(target: String) -> void:
	var scene = get_tree()
	Global.respawn = null
	$AnimationPlayer.play("dissolve")
	await $AnimationPlayer.animation_finished
	if not scene.change_scene_to_file(target):
		pass
	$AnimationPlayer.play_backwards("dissolve")

func reload_current_scene() -> void:
	$AnimationPlayer.play("dissolve")
	await $AnimationPlayer.animation_finished
	if get_tree().reload_current_scene() != OK:
			pass
	$AnimationPlayer.play_backwards("dissolve")
	await $AnimationPlayer.animation_finished
	
