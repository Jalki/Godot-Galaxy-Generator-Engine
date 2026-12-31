extends Resource
class_name CelestialData

@export_group("Size")
@export var min_size: float
@export var max_size: float

enum CelestialBodyType {
	STAR,
	PLANET,
	MOON,
	ASTEROID,
	COMET,
	BLACKHOLE
}

@export_group("General")
@export var body: CelestialBodyType

@export_group("Minerals")
@export var minerals: MineralData

#This method gets overridden by its inherited classes DONT DELETE ITS ALRIGHT ITS EMPTY
func generate() -> void:
	pass

#Doing the same for the to_dict, starts as an empty function that gets overridden
func to_dict() -> Dictionary:
	return {}
