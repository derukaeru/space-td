class_name SquadLeader extends Soldier

@export var aura_radius: float = 150.0
@export var fire_rate_buff: float = 1.25
@export var accuracy_buff: float = 0.1

func _ready() -> void:
	super()
	add_to_group("leaders")
