class_name Grenade extends Node2D

var destination: Vector2
var speed: float = 250.0
var damage: float = 5.0
var radius: float = 60.0

func _process(delta: float) -> void:
	global_position = global_position.move_toward(destination, speed * delta)
	if global_position == destination:
		explode()

func explode() -> void:
	for robot: Robot in get_tree().get_nodes_in_group("robots"):
		if global_position.distance_to(robot.global_position) <= radius:
			robot.take_damage(damage)
	queue_free()
