extends Resource
class_name StarSystem

@export_group("System")
@export var system_name: String = ""
@export var seed: int = 0

@export_group("Celestial Bodies")
@export var stars: Array[CelestialBody] = []
@export var planets: Array[CelestialBody] = []
@export var asteroids: Array[CelestialBody] = []
@export var comets: Array[CelestialBody] = []


func print_details() -> void:
	print("")
	print("========================================")
	print("STAR SYSTEM: ", system_name)
	print("SEED: ", seed)
	print("========================================")

	print("")
	print("STARS: ", stars.size())

	for star in stars:
		star.print_details(2)

	print("")
	print("PLANETS: ", planets.size())

	for planet in planets:
		planet.print_details(2)

	print("")
	print("ASTEROIDS: ", asteroids.size())

	for asteroid in asteroids:
		asteroid.print_details(2)

	print("")
	print("COMETS: ", comets.size())

	for comet in comets:
		comet.print_details(2)

	print("")
	print("========================================")
	print("END STAR SYSTEM")
	print("========================================")

func to_dict() -> Dictionary:
	return {
		"seed": seed,
		"system_name": system_name,
		"stars": _bodies_to_array(stars),
		"planets": _bodies_to_array(planets),
		"asteroids": _bodies_to_array(asteroids),
		"comets": _bodies_to_array(comets)
	}


func _bodies_to_array(bodies: Array) -> Array:
	var result: Array = []
	for body in bodies:
		result.append(body.to_dict())
	return result
