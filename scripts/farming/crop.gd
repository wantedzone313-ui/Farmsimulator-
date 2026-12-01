extends Node3D
class_name Crop

@export var data: CropData

var planted_day: int = 0
var current_stage: int = 0
var is_ready: bool = false

@onready var mesh_instance: MeshInstance3D = $MeshInstance3D

func _ready() -> void:
	add_to_group("crops")
	TimeManager.day_changed.connect(_on_day_changed)
	if data == null:
		data = CropData.new()
		data.crop_name = "Wheat"
		data.growth_days = 3
		data.yield_amount = 4

func plant(day: int) -> void:
	planted_day = day
	current_stage = 0
	is_ready = false
	_update_visual()

func _on_day_changed(new_day: int) -> void:
	var days_passed = new_day - planted_day
	if days_passed >= data.growth_days:
		is_ready = true
		current_stage = 3
	else:
		current_stage = int((float(days_passed) / data.growth_days) * 3)
	_update_visual()

func _update_visual() -> void:
	var mat = StandardMaterial3D.new()
	match current_stage:
		0: mat.albedo_color = Color(0.25, 0.55, 0.15)
		1: mat.albedo_color = Color(0.35, 0.65, 0.2)
		2: mat.albedo_color = Color(0.5, 0.75, 0.25)
		3: mat.albedo_color = Color(0.95, 0.85, 0.2)
	mesh_instance.material_override = mat

func harvest() -> Dictionary:
	if not is_ready:
		return {}
	var result = {"name": data.crop_name, "amount": data.yield_amount}
	queue_free()
	return result
