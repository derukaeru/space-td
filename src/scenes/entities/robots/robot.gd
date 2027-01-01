class_name Robot extends Area2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

@export var max_health: float = 10.0
@export var health: float = max_health

func _ready() -> void:
	add_to_group("robots")

func take_damage(amt: float) -> void:
	health -= amt
	if health <= 0.0:
		die()

func die() -> void:
	sprite.play("dead")
	await sprite.animation_finished
	queue_free()
