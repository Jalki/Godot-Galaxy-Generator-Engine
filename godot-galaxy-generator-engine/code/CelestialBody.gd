extends Resource
class_name CelestialBody

@export_group("Identity")
@export var body_name: String = ""
@export var body_id: int = 0

@export_group("Data")
@export var data: CelestialData
#This is for saving it to a json file!
var bodyDetails = {}

@export_group("Generated Properties")
@export var age: float = 0.0
@export var size: float = 0.0

@export_group("Orbit")
@export var orbital_distance: float = 0.0
@export var orbital_period: float = 0.0
@export var eccentricity: float = 0.0

@export_group("Children")
@export var moons: Array[CelestialBody] = []



func print_details(indent: int = 0) -> void:
	var prefix := " ".repeat(indent)

	#print(prefix + "--------------------------------")
	#print(prefix + "Name: ", body_name)
	#print(prefix + "ID: ", body_id)

	if data == null:
		push_error("CelestialBody '%s' has no CelestialData!" % body_name)
		return

	#print(prefix + "Type: ", data.get_class())
	#print(prefix + "Size: ", size)
	#print(prefix + "Age: ", age)

	bodyDetails = {
		"Name: ": body_name,
		"ID: ": body_id,
		"Type: ": data.get_class(),
		"Size: ": size,
		"Age: ": age}
	
	if orbital_distance > 0:
		#print(prefix + "Orbital Distance: %.3f AU" % orbital_distance)
		#print(prefix + "Orbital Period: %.3f years" % orbital_period)
		#print(prefix + "Eccentricity: %.3f" % eccentricity)
		bodyDetails["Orbital Distance"] = orbital_distance
		bodyDetails["Orbital Period"] = orbital_period
		bodyDetails["Eccentricity"] = eccentricity
		

	if moons.size() > 0:
		#print(prefix + "Moons: ", moons.size())
		bodyDetails["Moons"] = moons.size()

		for moon in moons:
			moon.print_details()

	#print(prefix + "--------------------------------")
	

func to_dict() -> Dictionary:
	var moon_data: Array[Dictionary] = []
	for moon in moons:
		moon_data.append(moon.to_dict())

	var data_dict: Dictionary = {}
	if data != null:
		if data.has_method("to_dict"):
			data_dict = data.to_dict()
		else:
			push_warning("%s needs a to_dict() method" % data.get_class())

	return {
		"body_name": body_name,
		"body_id": body_id,
		"age": age,
		"size": size,
		"orbital_distance": orbital_distance,
		"orbital_period": orbital_period,
		"eccentricity": eccentricity,
		"data_type": data.get_class() if data != null else "",
		"data": data_dict,
		"moons": moon_data
	}
