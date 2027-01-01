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

const place_offset := Vector2(0.0, 4.0)
const min_space: float = 16.0

var energy: int = 1000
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
	ui.change_energy(energy, 0)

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

func can_afford() -> bool:
	return energy >= energy_costs[selected_soldier]

func summon_wave() -> void:
	pass

func get_place_position() -> Vector2:
	return get_global_mouse_position() + place_offset

func is_spot_free(pos: Vector2) -> bool:
	for soldier: Node2D in soldiers_container.get_children():
		if soldier.global_position.distance_to(pos) < min_space:
			return false
	return true

func add_soldier() -> void:
	var pos: Vector2 = get_global_mouse_position()
	if not can_place or not is_spot_free(pos): return
	
	var cost := energy_costs[selected_soldier]
	if energy < cost:
		return
	energy -= cost
	ui.change_energy(energy, cost)
	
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
	if a and not can_afford(): 
		ui.change_placing_cursor(false)
		return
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
