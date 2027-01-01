class_name Soldier extends Node2D

enum projectiles {
	none,
	bullet,
	grenade
}

@export var projectile: projectiles = projectiles.bullet
@export var p_speed: float = 5.0
@export var p_range: float = 10.0
@export var fire_rate: float = 0.05
@export var p_accuracy: float = 0.8

var fire_timer: float = 0.0

@export var max_health: float = 10.0
var health: float = max_health

var target: Robot

func _process(_delta: float) -> void:
	pass

func shoot() -> void:
	pass
