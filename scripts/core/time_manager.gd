extends Node

signal day_changed(new_day: int)
signal time_changed(hour: float)

@export var day_length_minutes: float = 8.0

var current_day: int = 1
var current_hour: float = 6.0
var time_paused: bool = false

func _process(delta: float) -> void:
	if time_paused:
		return
	var hours_per_second = 24.0 / (day_length_minutes * 60.0)
	current_hour += hours_per_second * delta
	if current_hour >= 24.0:
		current_hour -= 24.0
		current_day += 1
		day_changed.emit(current_day)
	time_changed.emit(current_hour)
	_update_sun()

func _update_sun() -> void:
	var sun = get_node_or_null("/root/Main/Sun")
	if sun:
		var angle = (current_hour / 24.0) * TAU - PI/2.0
		sun.rotation.x = angle
		var intensity = max(0.08, sin((current_hour - 6.0) / 12.0 * PI))
		sun.light_energy = intensity * 1.5

func sleep_to_morning() -> void:
	current_hour = 6.0
	current_day += 1
	day_changed.emit(current_day)
	time_changed.emit(current_hour)
