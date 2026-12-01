extends Vehicle

@onready var camera: Camera3D = $Camera3D

func _ready() -> void:
	add_to_group("player_vehicle")
	camera.current = true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("plant"):
		_try_plant()
	elif event.is_action_pressed("harvest"):
		_try_harvest()

func _try_plant() -> void:
	var crop_scene = load("res://scenes/crops/crop.tscn")
	var crop = crop_scene.instantiate()
	get_parent().add_child(crop)
	crop.global_position = global_position - global_transform.basis.z * 3.5
	crop.plant(TimeManager.current_day)
	print("Planted!")

func _try_harvest() -> void:
	for crop in get_tree().get_nodes_in_group("crops"):
		if global_position.distance_to(crop.global_position) < 4.5:
			var result = crop.harvest()
			if result.size() > 0:
				Inventory.add_item(result.name, result.amount)
