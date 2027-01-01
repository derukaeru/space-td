class_name Bullet extends Area2D

var speed: float = 0.0
var dir: Vector2 = Vector2.ZERO

func _process(delta: float) -> void:
	global_position += dir * speed * delta
