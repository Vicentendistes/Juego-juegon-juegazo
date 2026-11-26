extends Node

var levels := [
	"res://scenes/levels/0_tutorial.tscn",
	"res://scenes/levels/1_level.tscn",
	"res://scenes/levels/2_level.tscn",
	"res://scenes/levels/3_level.tscn",
	"res://scenes/levels/4_level.tscn",
	"res://scenes/levels/5_level.tscn",
]
var current_level = 0

var max_level = 0
var time_levels = []
var current_colection = []
var colection = []

var path = "user://db.json"
var db = {}

func _ready():
	time_levels.resize(levels.size())
	time_levels.fill(0)
	colection.resize(levels.size())
	colection.fill(0)
	load_data()

func load_data():
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return
	var saved_data = JSON.parse_string(file.get_as_text())
	if not saved_data is Dictionary:
		return
	db = saved_data
	max_level = int(db.get("max_level", max_level))
	var saved_times = db.get("time_levels", [])
	if saved_times is Array:
		for i in range(mini(time_levels.size(), saved_times.size())):
			time_levels[i] = saved_times[i]
	var saved_colection = db.get("colection", [])
	if saved_colection is Array:
		for i in range(mini(colection.size(), saved_colection.size())):
			colection[i] = saved_colection[i]

func save_data():
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		push_warning("No se pudo guardar la partida: " + error_string(FileAccess.get_open_error()))
		return
	file.store_line(JSON.stringify({"max_level": max_level, "time_levels": time_levels, "colection": colection}))

func clean_data():
	max_level = 6
	time_levels.fill(0)

func set_max_level(value)->void:
	if value > max_level:
		max_level = value

func set_max_time(value)->void:
	if value < time_levels[current_level] or time_levels[current_level] == 0:
		time_levels[current_level] = value

func set_max_colection(value)->void:
	if value > colection[current_level]:
		colection[current_level] = value
