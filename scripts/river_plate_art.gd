extends Node2D

## Small in-world affordance for the river photographic episode.
var plate_stage := 0


func _draw() -> void:
	# The plate rests on a worn stone lip at the edge of the water.
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-68, -8), Vector2(-54, -24), Vector2(51, -22),
			Vector2(69, -5), Vector2(60, 22), Vector2(-55, 24)
		]),
		Color("#77786a")
	)
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-59, -8), Vector2(-48, -18), Vector2(46, -17),
			Vector2(59, -4), Vector2(52, 16), Vector2(-49, 18)
		]),
		Color("#9a9782")
	)
	# Glass edges and a faint silvering make the object readable against the river.
	var glass_alpha := 0.42 if plate_stage == 0 else 0.62
	draw_rect(Rect2(-34, -13, 68, 28), Color(0.73, 0.82, 0.78, glass_alpha))
	draw_rect(Rect2(-34, -13, 68, 28), Color("#e6e2ce", 0.72), false, 1.5)
	draw_line(Vector2(-28, -7), Vector2(27, -7), Color("#edf0dc", 0.58), 1.2)
	draw_line(Vector2(-28, 7), Vector2(27, 7), Color("#82968d", 0.55), 1.0)
	# Registration marks are present before the player aligns the plate.
	for mark_x in [-24.0, 24.0]:
		draw_line(Vector2(mark_x - 4, -2), Vector2(mark_x + 4, -2), Color("#eee8d4", 0.86), 1.2)
		draw_line(Vector2(mark_x, -6), Vector2(mark_x, 2), Color("#eee8d4", 0.86), 1.2)
	if plate_stage == 0:
		draw_colored_polygon(
			PackedVector2Array([Vector2(-13, -15), Vector2(4, -18), Vector2(13, -7), Vector2(-4, -4)]),
			Color("#777b61", 0.86)
		)
	elif plate_stage >= 2:
		# Two indistinct silhouettes appear in the reflected area; no faces are drawn.
		draw_line(Vector2(-12, -1), Vector2(-15, 7), Color("#384743", 0.78), 2.4)
		draw_circle(Vector2(-12, -4), 2.5, Color("#384743", 0.78))
		draw_line(Vector2(10, -1), Vector2(14, 7), Color("#384743", 0.78), 2.4)
		draw_circle(Vector2(10, -4), 2.5, Color("#384743", 0.78))
		draw_line(Vector2(-22, 11), Vector2(22, 11), Color("#dce6d5", 0.62), 1.0)
