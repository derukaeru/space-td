extends Node2D

@onready var ui: UI = $ui

@onready var soldiers_container: Node2D = $soldiers
@onready var robots_container: Node2D = $robots

var energy: int = 100

enum soldiers {
	assault,
	grenadier,
	squad_leader,
	sniper,
	machine_gunner,
}
var selected_soldier: soldiers
var is_placing: bool = false

enum robots {
	hornet,
	scarab,
	spider,
	wasp
}

func _start() -> void:
	pass
	
func _ready() -> void:
	ui.soldier_selected.connect(soldier_selected)
	ui.change_energy(energy)

func _process(_delta: float) -> void:
	pass





func _input(event: InputEvent) -> void:
	if event.is_action_pressed("right_click") and is_placing:
		toggle_placing_mode(false)
		ui.change_cursor(UI.cursors.pointer)
		

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click") and is_placing:
			add_soldier()


func soldier_selected(index: int) -> void:
	selected_soldier = index as soldiers
	toggle_placing_mode(true)
	ui.change_cursor(UI.cursors.placing)

func summon_wave() -> void:
	pass

func add_soldier() -> void:
	var soldier_name: String = soldiers.find_key(selected_soldier)
	var soldier_instance: Node2D = load(Registry.UID[soldier_name]).instantiate()
	
	soldiers_container.add_child(soldier_instance)
	soldier_instance.global_position = get_global_mouse_position()

func toggle_placing_mode(a: bool = true) -> void:
	is_placing = a
	ui.toggle_placing_mode(a)
