extends MarginContainer

@onready var fullscreen = $"%Fullscreen"
@onready var back = $"%Back"
@onready var music = $"%Music"
@onready var sound = $"%Sound"
@onready var tiempo = $"%Tiempo"
@onready var clean = $"%Clean"

func _ready():
	if ((get_window().mode == Window.MODE_EXCLUSIVE_FULLSCREEN) or (get_window().mode == Window.MODE_FULLSCREEN)):
		fullscreen.button_pressed = true
		
	if Global.time_show:
		tiempo.button_pressed = true
	clean.connect("pressed", Callable(self, "_on_clean_pressed"))
	back.connect("pressed", Callable(self, "_on_back_pressed"))
	fullscreen.connect("toggled", Callable(self, "_on_fullscreen_toggled"))
	fullscreen.grab_focus()
	tiempo.connect("toggled", Callable(self, "_on_tiempo_toggled"))
	music.connect("value_changed", Callable(self, "_on_Music_value_changed"))
	music.value = MusicController.volume
	
	
func _on_back_pressed():
	if get_tree().change_scene_to_file("res://ui/main_menu.tscn") != OK:
		print("error al cambiar de escena")


func _on_fullscreen_toggled(button_pressed):
	get_window().mode = Window.MODE_EXCLUSIVE_FULLSCREEN if (button_pressed) else Window.MODE_WINDOWED

func _on_tiempo_toggled(button_pressed):
	Global.time_show = button_pressed
	
func _on_Music_value_changed(value):
	MusicController.volume = value
	MusicController.update()

func _on_clean_pressed():
	Data.clean_data()
	
