extends Area2D

var drawing: bool = false

var placing_area_radius: float = 67.0
var placing_area_dots: int = 36

func _process(_delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	if not drawing: return
	var angle_step = TAU / placing_area_dots
	for i in range(placing_area_dots):
		var angle = i / angle_step + ((Time.get_ticks_msec() / 2400.0))
		draw_arc(Vector2.ZERO, placing_area_radius, angle, angle + (angle_step * 0.5), 4, Color("ffffffff"), 2)
