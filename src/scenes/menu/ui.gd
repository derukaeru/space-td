class_name UI extends CanvasLayer

@onready var cursor: Sprite2D = $cursor
@onready var placing_cursor: AnimatedSprite2D = $placing_cursor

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
		var position: Vector2 = event.position
		cursor.position = position
		placing_cursor.position = position

func change_cursor(to_cur: cursors) -> void:
	current_cursor = to_cur
	if to_cur == cursors.placing:
		placing_cursor.show()
		cursor.hide()
	else:
		cursor.texture = Registry.cursors[cursors.find_key(current_cursor)]
		placing_cursor.hide()
		cursor.show()
	
func select_soldier(_button: Node, index: int) -> void:
	soldier_selected.emit(index)

func hotbar_mouse_entered() -> void:
	change_cursor(cursors.hand_pointer)

func hotbar_mouse_exited() -> void:
	if not is_placing:
		change_cursor(cursors.pointer)
	else:
		change_cursor(cursors.placing)
