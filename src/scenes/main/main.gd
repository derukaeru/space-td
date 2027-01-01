extends Node2D

@onready var ui: UI = $ui

@onready var soldiers_container: Node2D = $soldiers
@onready var robots_container: Node2D = $robots
@onready var camera: Camera2D = $Camera2D

@onready var placeable_area: Area2D = $placeable

enum soldiers {
	assault,
	grenadier,
	squad_leader,
	sniper,
	machine_gunner,
}
var selected_soldier: soldiers
var is_placing: bool = false
var can_place: bool = false

var energy: int = 100
var energy_costs: Array[int] = [50, 150, 300, 250, 250]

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
	if not can_place: return
	
	var soldier_name: String = soldiers.find_key(selected_soldier)
	var soldier_instance: Node2D = load(Registry.UID[soldier_name]).instantiate()
	
	soldiers_container.add_child(soldier_instance)
	soldier_instance.global_position = get_global_mouse_position() + Vector2(0.0, 4.0)

func toggle_placing_mode(a: bool = true) -> void:
	is_placing = a
	ui.toggle_placing_mode(a)
	
	if a:
		placeable_area.open()
	else:
		placeable_area.close()

func set_place_permission(a: bool = false) -> void:
	if is_placing:
		can_place = a
	ui.change_placing_cursor(a)

func _on_placeable_mouse_entered() -> void:
	set_place_permission(true)

func _on_placeable_mouse_exited() -> void:
	set_place_permission(false)

func _on_core_mouse_entered() -> void:
	set_place_permission(false)

func _on_core_mouse_exited() -> void:
	set_place_permission(true)
