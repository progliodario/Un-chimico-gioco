extends Node2D

var prop_kind := "tree"
var sway_phase := 0.0


func _process(delta: float) -> void:
	if prop_kind == "tree":
		sway_phase += delta
		queue_redraw()


func _draw() -> void:
	match prop_kind:
		"tree":
			_draw_tree()
		"bench":
			_draw_bench()
		"lamp":
			_draw_lamp()


func _draw_tree() -> void:
	var sway := sin(sway_phase * 0.65) * 1.4
	draw_circle(Vector2(5, 15), 27, Color("#344437", 0.30))
	draw_rect(Rect2(-5, -2, 10, 23), Color("#65513d"))
	draw_circle(Vector2(sway, -12), 27, Color("#526b4c"))
	draw_circle(Vector2(-9 + sway, -22), 16, Color("#84916a", 0.82))
	draw_circle(Vector2(11 + sway, -8), 13, Color("#71845d", 0.88))
	draw_circle(Vector2(-4 + sway, -3), 9, Color("#9aa077", 0.62))


func _draw_bench() -> void:
	draw_rect(Rect2(-31, -10, 62, 8), Color("#705746"))
	draw_rect(Rect2(-29, -21, 58, 7), Color("#80634d"))
	draw_rect(Rect2(-25, -2, 6, 18), Color("#4b4035"))
	draw_rect(Rect2(19, -2, 6, 18), Color("#4b4035"))
	draw_rect(Rect2(-31, -25, 62, 5), Color("#96775a"))


func _draw_lamp() -> void:
	draw_line(Vector2(0, 0), Vector2(0, -58), Color("#4d4a3e"), 5.0)
	draw_line(Vector2(0, -58), Vector2(14, -58), Color("#4d4a3e"), 4.0)
	draw_circle(Vector2(15, -56), 7, Color("#e0c58d", 0.82))
	draw_circle(Vector2(15, -56), 16, Color("#e0c58d", 0.12))
