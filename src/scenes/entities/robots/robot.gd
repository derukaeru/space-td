class_name Robot extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

@export var max_health: float = 10.0
@export var health: float = max_health
