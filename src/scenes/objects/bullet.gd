class_name Bullet extends Area2D

var speed: float = 0.0
var dir: Vector2 = Vector2.ZERO
var damage: float = 0.0

var max_distance: float = 500.0
var travelled: float = 0.0

func _ready() -> void:
	area_entered.connect(hit)
	body_entered.connect(hit)

func _process(delta: float) -> void:
	global_position += dir * speed * delta
	
	travelled += speed * delta
	if travelled >= max_distance:
		queue_free()

func hit(coll: Node) -> void:
	if coll is not Robot: return
	if coll.health <= 0.0: return
	
	coll.take_damage(damage)
	queue_free()
