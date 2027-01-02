class_name Soldier extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var bullet_spawn: Marker2D = $AnimatedSprite2D/bullet_spawn
@onready var shoot_particle: GPUParticles2D = $AnimatedSprite2D/bullet_spawn/shoot_particle

enum projectiles {
	none,
	bullet,
	grenade
}

@export var projectile: projectiles = projectiles.bullet
@export var p_speed: float = 5.0
@export var p_range: float = 10.0
@export var p_damage: float = 2.0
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

func _process(delta: float) -> void:
	fire_timer = max(fire_timer - delta, 0.0)
	if not is_target_valid():
		target = find_target()
	if target:
		var facing_left: bool = target.global_position.x < global_position.x
		sprite.scale.x = -1.0 if facing_left else 1.0
		
		if fire_timer == 0.0:
			shoot()
			fire_timer = get_cooldown()

func is_target_valid() -> bool:
	return is_instance_valid(target) and in_range(target) and target.health > 0.0

func in_range(node: Robot) -> bool:
	return global_position.distance_to(node.global_position) <= p_range

func find_target() -> Robot:
	var best: Robot = null
	var best_dist: float = p_range
	for robot: Robot in get_tree().get_nodes_in_group("robots"):
		var d: float = global_position.distance_to(robot.global_position)
		if d <= best_dist and robot.health > 0.0:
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
	match projectile:
		projectiles.bullet:
			fire_bullet()
		projectiles.grenade:
			throw_grenade()

func fire_bullet() -> void:
	var spread: float = (1.0 - get_accuracy()) * 0.5
	var b: Bullet = bullet.instantiate()
	
	b.dir = global_position.direction_to(target.global_position).rotated(randf_range(-spread, spread))
	b.speed = p_speed
	b.max_distance = p_range
	b.damage = p_damage
	
	get_tree().current_scene.add_child(b)
	b.global_position = bullet_spawn.global_position
	shoot_particle.emitting = true

func throw_grenade() -> void:
	var g: Grenade = grenade.instantiate()
	var error: float = (1.0 - get_accuracy()) * 60.0
	
	g.destination = target.global_position + Vector2.from_angle(randf() * TAU) * randf() * error
	g.speed = p_speed
	g.damage = p_damage
	
	get_tree().current_scene.add_child(g)
	g.global_position = bullet_spawn.global_position

func take_damage(amt: float) -> void:
	health -= amt
	if health <= 0.0:
		die()

func die() -> void:
	sprite.play("dead")
	await sprite.animation_finished
	queue_free()
