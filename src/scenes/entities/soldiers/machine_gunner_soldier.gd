class_name MachineGunner extends Soldier

var heat: float = 0.0
var overheated: bool = false

func _process(delta: float) -> void:
	heat = max(heat - delta * 0.3, 0.0)
	if heat == 0.0:
		overheated = false
	super(delta)

func shoot() -> void:
	if overheated:
		return
	super()
	heat += 0.06
	overheated = heat >= 1.0
