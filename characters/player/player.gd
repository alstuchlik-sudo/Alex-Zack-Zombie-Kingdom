extends CharacterBody3D

@export var move_speed: float = 4.0
@export var rotation_speed: float = 10.0

func _physics_process(delta: float) -> void:
	var input_vector: Vector2 = InputService.get_movement_vector()
	var direction := Vector3(input_vector.y, 0.0, -input_vector.x)

	velocity.x = direction.x * move_speed
	velocity.z = direction.z * move_speed

	if direction.length() > 0.01:
		var target_transform: Transform3D = global_transform.looking_at(global_transform.origin + direction, Vector3.UP)
		rotation.y = lerp_angle(rotation.y, target_transform.basis.get_euler().y, rotation_speed * delta)

	move_and_slide()
