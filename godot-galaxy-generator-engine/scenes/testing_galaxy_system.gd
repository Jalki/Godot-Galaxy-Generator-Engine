extends Node

#Sets the size, for right now, from x-y: 1-100
#Every tile is a chance a star can and will be generated!
#Later, it will be a vector2d coordinate, and maybe vector3d :) since the universe is at least 3 dimensional!
@export var GalaxySize: int
#Roles against chance of nothing being at tile!
@export var GalaxyStarDensity: float

func _ready() -> void:
	generateGalaxy()

func generateGalaxy():
	
	for i in GalaxySize:
		var generator := StarSystemGenerator.new()
		var StarNum = i
		add_child(generator)              # Node must be in the tree

		var system: StarSystem = generator.generate_system()
		# Pass a fixed seed while iterating:
		# var system: StarSystem = generator.generate_system(12345)
		print("Star System Number: ", StarNum)
		print("Generated system: ", system.system_name)
		print("Stars: ", system.stars.size())
		print("Planets: ", system.planets.size())
		print("Asteroids: ", system.asteroids.size())
		print("Comets: ", system.comets.size())

func save_to_json(file_path: String, data: Dictionary) -> void:
	var json_string := JSON.stringify(data, "\t")
	
	var file := FileAccess.open(file_path, FileAccess.WRITE)
	
	if file == null:
		push_error("Failed to open file for writing!: " + str(FileAccess.get_open_error()))
	
	file.store_string(json_string)

func load_to_json():
	pass
