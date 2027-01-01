class_name UI extends CanvasLayer

@onready var pause_screen: PauseScreen = $pause_screen

@onready var cursor: Sprite2D = $cursor
@onready var placing_cursor: AnimatedSprite2D = $placing_cursor
@onready var selection_icon: TextureRect = $hotbar/selection_icon

@onready var energy_label: Label = $energy_label

@onready var lc_icon: Sprite2D = $left_click_icon
@onready var rc_icon: Sprite2D = $right_click_icon

signal soldier_selected(index: int)
var is_placing: bool = false

enum cursors {
	pointer,
	hand_pointer,
	hand_grab,
	hand_hover,
	placing
}
var current_cursor: cursors = cursors.pointer

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var pos: Vector2 = event.position
		placing_cursor.position = pos
	
	if Input.is_action_pressed("ui_cancel"):
		if get_tree().paused:
			pause_screen.close()
			get_tree().paused = false
		else:
			get_tree().paused = true
			pause_screen.open()

func change_cursor(to_cur: cursors) -> void:
	current_cursor = to_cur
	if to_cur == cursors.placing:
		placing_cursor.show()
		cursor.hide()
	else:
		cursor.texture = Registry.cursors[cursors.find_key(current_cursor)]
		placing_cursor.hide()
		cursor.show()

func change_placing_cursor(a: bool = false) -> void:
	var current_frame: int = placing_cursor.frame
	var current_progress: float = placing_cursor.frame_progress
	
	if a:
		placing_cursor.play("default")
	else:
		placing_cursor.play("wrong")
	
	placing_cursor.set_frame_and_progress(current_frame, current_progress)

func select_soldier(button: TextureButton, index: int) -> void:
	soldier_selected.emit(index)
	selection_icon.position = button.position
	selection_icon.show()

func hotbar_mouse_entered() -> void:
	change_cursor(cursors.hand_pointer)

func hotbar_mouse_exited() -> void:
	if not is_placing:
		change_cursor(cursors.pointer)
	else:
		change_cursor(cursors.placing)

func toggle_placing_mode(mode: bool = true) -> void:
	is_placing = mode
	if not is_placing:
		lc_icon.hide()
		rc_icon.hide()
		
		selection_icon.hide()
	else:
		lc_icon.show()
		rc_icon.show()

func change_energy(amt: int, cost: int) -> void:
	energy_label.text = str(amt)
	var label: LabelParticle = LabelParticle.new()
	add_child(label)
	
	label.text = "- " + str(cost)
	label.label_settings = LabelSettings.new()
	label.label_settings.outline_color = Color("000")
	label.label_settings.outline_size = 4
	
	label.position = energy_label.position + Vector2(16, 0)
