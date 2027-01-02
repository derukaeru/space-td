class_name Robot extends Area2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

@export var p_speed: float = 5.0
@export var p_range: float = 10.0
@export var p_damage: float = 2.0
@export var fire_rate: float = 0.5
@export_range(0.0, 1.0) var p_accuracy: float = 0.8
@export var max_health: float = 10.0

var fire_timer: float = 0.0
var health: float
var target: Node2D
var bullet: PackedScene = load(Registry.UID["robot_bullet"])

func _ready() -> void:
	health = max_health
	add_to_group("robots")

func _process(delta: float) -> void:
	fire_timer = max(fire_timer - delta, 0.0)
	if not is_target_valid():
		target = find_target()
	if target and fire_timer == 0.0:
		sprite.flip_h = target.global_position.x < global_position.x
		shoot()
		fire_timer = fire_rate

func is_target_valid() -> bool:
	return is_instance_valid(target) and in_range(target) and target.health > 0.0

func in_range(node: Soldier) -> bool:
	return global_position.distance_to(node.global_position) <= p_range

func find_target() -> Soldier:
	var best: Soldier = null
	var best_dist: float = p_range
	for robot: Soldier in get_tree().get_nodes_in_group("soldiers"):
		var d: float = global_position.distance_to(robot.global_position)
		if d <= best_dist and robot.health > 0.0:
			best = robot
			best_dist = d
	
	return best

func shoot() -> void:
	var spread: float = p_accuracy * 0.5
	var b: Bullet = bullet.instantiate()
	
	b.dir = global_position.direction_to(target.global_position).rotated(randf_range(-spread, spread))
	b.speed = p_speed
	b.max_distance = p_range
	b.damage = p_damage
	
	get_tree().current_scene.add_child(b)
	b.global_position = global_position

func take_damage(amt: float) -> void:
	health -= amt
	if health <= 0.0:
		die()

func die() -> void:
	sprite.play("dead")
	await sprite.animation_finished
	queue_free()
