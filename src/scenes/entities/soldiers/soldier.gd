class_name Soldier extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

enum projectiles {
	none,
	bullet,
	grenade
}

@export var projectile: projectiles = projectiles.bullet
@export var p_speed: float = 5.0
@export var p_range: float = 10.0
@export var fire_rate: float = 0.5
@export_range(0.0, 1.0) var p_accuracy: float = 0.8
@export var max_health: float = 10.0

var fire_timer: float = 0.0
var health: float
var target: Robot
var bullet: PackedScene = load(Registry.UID["bullet"])
var grenade: PackedScene = load(Registry.UID["grenade"])

func _ready() -> void:
	health = max_health
	add_to_group("soldiers")

func _process(_delta: float) -> void:
	pass

func is_target_valid() -> bool:
	return is_instance_valid(target) and in_range(target)

func in_range(node: Robot) -> bool:
	return global_position.distance_to(node.global_position) <= p_range

func find_target() -> Robot:
	var best: Robot = null
	var best_dist: float = p_range
	for robot: Robot in get_tree().get_nodes_in_group("robots"):
		var d: float = global_position.distance_to(robot.global_position)
		if d <= best_dist:
			best = robot
			best_dist = d
	return best

func get_cooldown() -> float:
	var leader: SquadLeader = get_leader()
	return fire_rate * (1.0 / leader.fire_rate_buff if leader else 1.0)

func get_accuracy() -> float:
	var leader: SquadLeader = get_leader()
	return min(p_accuracy + (leader.accuracy_buff if leader else 0.0), 1.0)

func get_leader() -> SquadLeader:
	for leader: SquadLeader in get_tree().get_nodes_in_group("leaders"):
		if leader != self and global_position.distance_to(leader.global_position) <= leader.aura_radius:
			return leader
	return null

func shoot() -> void:
	pass

func fire_bullet() -> void:
	pass

func throw_grenade() -> void:
	pass

func take_damage(amt: float) -> void:
	health -= amt
	if health <= 0.0:
		die()

func die() -> void:
	sprite.play("dead")
	await sprite.animation_finished
	queue_free()
