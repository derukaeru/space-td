extends Area2D

var drawing: bool = false

var default_par: float = 67.0
var default_pad: int = 36

var placing_area_radius: float = 0
var placing_area_dots: int = 36

func _process(_delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	if not drawing: return
	var angle_step = TAU / placing_area_dots
	var cap_angle = 1.0 / max(placing_area_radius, 1.0)
	for i in range(placing_area_dots):
		var angle = i / angle_step + ((Time.get_ticks_msec() / 2700.0))
		
		draw_arc(Vector2.ZERO, placing_area_radius, angle - cap_angle, angle + cap_angle + (angle_step * 0.5), 4, Color("000000ff"), 4)
		draw_arc(Vector2.ZERO, placing_area_radius, angle, angle + (angle_step * 0.5), 4, Color("ffffffff"), 2)

func open() -> void:
	if drawing: return
	
	var tw: Tween = get_tree().create_tween()
	tw.tween_method(set_radius, 0, default_par, 0.3)
	
	await get_tree().process_frame
	drawing = true

func close() -> void:
	var tw: Tween = get_tree().create_tween()
	tw.tween_method(set_radius, default_par, 0, 0.2)
	
	await tw.finished
	
	drawing = false
	placing_area_dots = default_pad
	placing_area_radius = 0

func set_radius(i: float) -> void:
	placing_area_radius = i

func set_dots(i: int) -> void:
	placing_area_dots = i
