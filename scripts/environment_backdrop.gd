extends Control

var place_id := "darkroom"


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	queue_redraw()


func set_place(value: String) -> void:
	place_id = value
	queue_redraw()


func _draw() -> void:
	var w := size.x
	var h := size.y
	var ground := h * 0.72
	match place_id:
		"darkroom":
			_draw_darkroom(w, h, ground)
		"square":
			_draw_square(w, h, ground)
		"station":
			_draw_station(w, h, ground)
		"house":
			_draw_house(w, h, ground)
		"river":
			_draw_river(w, h, ground)
		"cinema":
			_draw_cinema(w, h, ground)
		_:
			draw_rect(Rect2(Vector2.ZERO, size), Color("#25292a"))


func _draw_darkroom(w: float, h: float, ground: float) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#292426"))
	draw_rect(Rect2(w * 0.08, h * 0.12, w * 0.84, h * 0.56), Color("#383034"))
	draw_rect(Rect2(w * 0.12, h * 0.58, w * 0.76, h * 0.08), Color("#17191a"))
	draw_circle(Vector2(w * 0.78, h * 0.18), h * 0.055, Color("#a34f42", 0.55))
	draw_rect(Rect2(w * 0.22, ground, w * 0.56, h * 0.12), Color("#111617"))
	for i in range(3):
		draw_rect(Rect2(w * (0.25 + i * 0.18), ground + h * 0.02, w * 0.13, h * 0.035), Color("#718080", 0.55))


func _draw_square(w: float, h: float, ground: float) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#42403a"))
	draw_rect(Rect2(0, h * 0.16, w * 0.24, h * 0.48), Color("#75695b"))
	draw_rect(Rect2(w * 0.26, h * 0.25, w * 0.22, h * 0.39), Color("#625b52"))
	draw_rect(Rect2(w * 0.68, h * 0.12, w * 0.25, h * 0.52), Color("#82715e"))
	for x in [0.06, 0.13, 0.32, 0.40, 0.74, 0.84]:
		draw_rect(Rect2(w * x, h * 0.3, w * 0.045, h * 0.1), Color("#c2a17a", 0.55))
	draw_rect(Rect2(0, ground, w, h - ground), Color("#333433"))
	draw_line(Vector2(0, ground + h * 0.09), Vector2(w, ground + h * 0.09), Color("#8d8170", 0.35), 2.0)


func _draw_station(w: float, h: float, ground: float) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#30383a"))
	draw_rect(Rect2(w * 0.08, h * 0.16, w * 0.84, h * 0.43), Color("#596064"))
	draw_rect(Rect2(w * 0.14, h * 0.23, w * 0.72, h * 0.25), Color("#303a40"))
	draw_rect(Rect2(0, ground, w, h - ground), Color("#272a2b"))
	for i in range(5):
		draw_line(Vector2(w * (0.05 + i * 0.2), ground), Vector2(w * (0.01 + i * 0.23), h), Color("#8b8377", 0.65), 3.0)
	draw_line(Vector2(0, h * 0.88), Vector2(w, h * 0.88), Color("#b7a88f", 0.65), 3.0)
	draw_circle(Vector2(w * 0.78, h * 0.22), h * 0.07, Color("#c4ad8c", 0.65))


func _draw_house(w: float, h: float, ground: float) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#292f2b"))
	draw_rect(Rect2(w * 0.1, h * 0.12, w * 0.8, h * 0.62), Color("#514a3d"))
	draw_rect(Rect2(w * 0.58, h * 0.2, w * 0.2, h * 0.32), Color("#9b9b84", 0.75))
	draw_line(Vector2(w * 0.68, h * 0.2), Vector2(w * 0.68, h * 0.52), Color("#514a3d"), 4.0)
	draw_line(Vector2(w * 0.58, h * 0.36), Vector2(w * 0.78, h * 0.36), Color("#514a3d"), 4.0)
	draw_rect(Rect2(w * 0.18, h * 0.55, w * 0.28, h * 0.1), Color("#302c27"))
	draw_rect(Rect2(w * 0.24, h * 0.65, w * 0.035, h * 0.13), Color("#302c27"))
	draw_rect(Rect2(w * 0.39, h * 0.65, w * 0.035, h * 0.13), Color("#302c27"))


func _draw_river(w: float, h: float, ground: float) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#384347"))
	draw_rect(Rect2(0, h * 0.42, w, h * 0.58), Color("#344d55"))
	draw_polygon(PackedVector2Array([Vector2(0, h * 0.56), Vector2(w, h * 0.45), Vector2(w, h * 0.72), Vector2(0, h * 0.82)]), PackedColorArray([Color("#52666a")]))
	for i in range(5):
		var y := h * (0.58 + i * 0.065)
		draw_line(Vector2(w * 0.08, y), Vector2(w * 0.9, y - h * 0.035), Color("#a2b0a7", 0.25), 2.0)
	draw_line(Vector2(w * 0.08, h * 0.43), Vector2(w * 0.92, h * 0.43), Color("#b3a28c", 0.8), 5.0)
	for x in [0.12, 0.25, 0.75, 0.88]:
		draw_line(Vector2(w * x, h * 0.38), Vector2(w * x, h * 0.47), Color("#b3a28c", 0.8), 4.0)


func _draw_cinema(w: float, h: float, ground: float) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#211f25"))
	draw_rect(Rect2(w * 0.22, h * 0.12, w * 0.56, h * 0.36), Color("#b4a58c", 0.35))
	draw_rect(Rect2(w * 0.25, h * 0.15, w * 0.5, h * 0.3), Color("#d0c4aa", 0.22))
	for row in range(2):
		for col in range(7):
			var x := w * (0.13 + col * 0.115)
			var y := h * (0.58 + row * 0.15)
			draw_rect(Rect2(x, y, w * 0.075, h * 0.09), Color("#754d4b", 0.9))
			draw_rect(Rect2(x - w * 0.008, y + h * 0.07, w * 0.09, h * 0.025), Color("#4b3435"))
