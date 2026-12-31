extends Node

#Sets the size, for right now, from x-y: 1-100
#Every tile is a chance a star can and will be generated!
#Later, it will be a vector2d coordinate, and maybe vector3d :) since the universe is at least 3 dimensional!
@export var GalaxySize: int
#Roles against chance of nothing being at tile!
@export var GalaxyStarDensity: float

const GALAXY_SAVE_PATH := "res://saves/"

func _ready() -> void:
	generate_galaxy()

func generate_galaxy():
	var systems: Array[Dictionary] = []
	
	for i in GalaxySize:
		var generator := StarSystemGenerator.new()
		var StarNum = i
		add_child(generator)              # Node must be in the tree

		var system: StarSystem = generator.generate_system()
		# Pass a fixed seed while iterating:
		# var system: StarSystem = generator.generate_system(12345)
		print("Star System Number: ", StarNum)
		print("Generated system: ", system.system_name)
		
		systems.append(system.to_dict())
		
		generator.queue_free()
	
	var galaxy_data := {
		"galaxy_size": GalaxySize,
		"star_density": GalaxyStarDensity,
		"systems": systems
	}
	
	save_to_json(galaxy_data)

func save_to_json(data: Dictionary) -> void:
	var err := DirAccess.make_dir_recursive_absolute(
		ProjectSettings.globalize_path(GALAXY_SAVE_PATH)
	)
	
	if err != OK:
		push_error("Could not create save folder. Error: %d" % err)
		return
	
	var path := GALAXY_SAVE_PATH + "/galaxy.json"
	var file := FileAccess.open(path, FileAccess.WRITE)
	
	if file == null:
		push_error("Could not open save file: %s" % FileAccess.get_open_error())
		return
	
	file.store_string(JSON.stringify(data, "\t"))
	file.close()
	
	print("Saved at: ", FileAccess.file_exists(path))
