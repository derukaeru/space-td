class_name UI extends CanvasLayer

@onready var cursor: Sprite2D = $cursor
@onready var placing_cursor: AnimatedSprite2D = $placing_cursor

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

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var position: Vector2 = event.position
		cursor.position = position

func change_cursor(to_cur: cursors) -> void:
	current_cursor = to_cur
	if to_cur == cursors.placing:
		placing_cursor.show()
		cursor.hide()
	else:
		cursor = Registry.cursors[cursors.keys().find(current_cursor)]
		cursor.show()
	
