extends Node2D

@onready var ui: CanvasLayer = $ui

enum soldiers {
	assault,
	grenadier,
	machine_gunner,
	sniper,
	squad_leader
}
var selected_soldier: soldiers
var is_placing: bool = false

func _start() -> void:
	pass
	
func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass





func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.is_pressed():
			if is_placing:
				is_placing = false
				ui.change_cursor(UI.cursors.pointer)




func summon_wave() -> void:
	pass

func add_soldier() -> void:
	pass
