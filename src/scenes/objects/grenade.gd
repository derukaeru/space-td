class_name Grenade extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var area: Area2D = $Area2D

var destination: Vector2
var speed: float = 250.0
var damage: float = 5.0
var radius: float = 20.0

func _process(delta: float) -> void:
	global_position = global_position.move_toward(destination, speed * delta)
	if global_position == destination:
		explode()

func explode() -> void:
	for robot: Robot in get_tree().get_nodes_in_group("robots"):
		if global_position.distance_to(robot.global_position) <= radius:
			robot.take_damage(damage)
	
	sprite.play("explode")
	area.monitoring = false
	
	await sprite.animation_finished
	queue_free()
