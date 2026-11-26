extends Node

var levels = []
var current_level = 0

var max_level = 0
var time_levels = []
var current_colection = []
var colection = []

var path = "user://db.json"
var db = {}

func _ready():
	#checks levels folder and add path to levels list
	var dir = DirAccess.open("res://scenes/levels/")
	dir.list_dir_begin() # TODOConverter3To4 fill missing arguments https://github.com/godotengine/godot/pull/40547
	while true:
		var file = dir.get_next()
		if file == "":
			break
		elif not file.begins_with("."):
			levels.append("res://scenes/levels/"+str(file))
			time_levels.append(0)
			colection.append(0)
	dir.list_dir_end()
	
	load_data()#load data file
	
func load_data():
	var file = FileAccess.open(path,FileAccess.READ)
	if not file.file_exists(path):
		return
	var content = file.get_as_text()
	file.close()
	var test_json_conv = JSON.new()
	test_json_conv.parse(content)
	db = test_json_conv.get_data()
	if "max_level" in db:
		max_level = db.max_level
	if "time_levels" in db:
		for i in range(len(time_levels)):
			if i < len(db.time_levels):
				time_levels[i] = db.time_levels[i]
	if "colection" in db:
		for i in range(len(colection)):
			if i < len(db.colection):
				colection[i] = db.colection[i]

func save_data():
	var file = FileAccess.open(path,FileAccess.WRITE)
	var save_data = {"max_level":max_level, "time_levels":time_levels, 'colection':colection}
	file.store_line(JSON.new().stringify(save_data))

func clean_data():
	max_level = 6
	time_levels = []
	for _i in range(len(levels)):
		time_levels.append(0)

func set_max_level(value)->void:
	if value > max_level:
		max_level = value
		
func set_max_time(value)->void:
	if value < time_levels[current_level] or time_levels[current_level]==0:
		time_levels[current_level] = value

func set_max_colection(value)->void:
	if value > colection[current_level]:
		colection[current_level] = value
	
