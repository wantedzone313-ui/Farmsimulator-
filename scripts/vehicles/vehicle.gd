extends RigidBody3D
class_name Vehicle

@export var max_speed: float = 14.0
@export var acceleration: float = 28.0
@export var turn_speed: float = 2.8

var is_controlled: bool = true

func _physics_process(delta: float) -> void:
	if not is_controlled:
		return
	var input = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var forward = -global_transform.basis.z
	apply_central_force(forward * input.y * acceleration)
	if linear_velocity.length() > 0.8:
		rotate_y(-input.x * turn_speed * delta)
	if linear_velocity.length() > max_speed:
		linear_velocity = linear_velocity.normalized() * max_speed
	linear_velocity *= 0.98
