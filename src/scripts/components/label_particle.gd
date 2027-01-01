class_name LabelParticle extends Label

@export var lifetime: float = 1.0
@export var gravity: float = 120.0
@export var upward_force: float = 50.0
@export var sideward_force: float = 20.0 
var time_alive: float = 0.0
var velocity: Vector2

func _ready() -> void:
	pop()

func _process(delta: float) -> void:
	velocity.y += gravity * delta
	position += velocity * delta
	
	time_alive += delta
	if time_alive >= lifetime:
		die()

func pop() -> void:
	velocity = Vector2(randf_range(-sideward_force, sideward_force), -upward_force)
	
	pivot_offset = size / 2.0
	scale = Vector2(0.5, 0.5)
	var tween := create_tween()
	tween.tween_property(self, "scale", Vector2.ONE, 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(self, "modulate:a", 0.0, lifetime * 0.5).set_delay(lifetime * 0.5)

func die() -> void:
	queue_free()
