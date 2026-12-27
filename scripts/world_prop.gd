extends Node2D

## Original hand-drawn town props. All coordinates are local to the prop origin.
const AMBIENT_REDRAW_INTERVAL := 1.0 / 30.0

var prop_kind := "tree"
var sway_phase := 0.0
var redraw_elapsed := 0.0


func _ready() -> void:
	# Give each animated prop a deterministic phase based on its placement.
	# This avoids synchronized wind motion without introducing randomness into tests or saves.
	sway_phase = fposmod(position.x * 0.017 + position.y * 0.011, TAU)


func _process(delta: float) -> void:
	if prop_kind in ["tree", "flowerbed", "clothesline", "awning"]:
		sway_phase = fposmod(sway_phase + delta, TAU)
		redraw_elapsed += delta
		if redraw_elapsed >= AMBIENT_REDRAW_INTERVAL:
			redraw_elapsed = fposmod(redraw_elapsed, AMBIENT_REDRAW_INTERVAL)
			queue_redraw()


func _draw() -> void:
	match prop_kind:
		"tree":
			_draw_tree()
		"bench":
			_draw_bench()
		"lamp":
			_draw_lamp()
		"planter":
			_draw_planter()
		"bicycle":
			_draw_bicycle()
		"noticeboard":
			_draw_noticeboard()
		"mailbox":
			_draw_mailbox()
		"crate":
			_draw_crate()
		"trash_bin":
			_draw_trash_bin()
		"awning":
			_draw_awning()
		"flowerbed":
			_draw_flowerbed()
		"fence":
			_draw_fence()
		"clothesline":
			_draw_clothesline()
		"street_sign":
			_draw_street_sign()


func _draw_tree() -> void:
	var sway := sin(sway_phase * 0.65) * 1.4
	draw_circle(Vector2(5, 15), 27, Color("#344437", 0.30))
	draw_rect(Rect2(-5, -2, 10, 23), Color("#65513d"))
	draw_circle(Vector2(sway, -12), 27, Color("#526b4c"))
	draw_circle(Vector2(-9 + sway, -22), 16, Color("#84916a", 0.82))
	draw_circle(Vector2(11 + sway, -8), 13, Color("#71845d", 0.88))
	draw_circle(Vector2(-4 + sway, -3), 9, Color("#9aa077", 0.62))


func _draw_bench() -> void:
	draw_colored_polygon(PackedVector2Array([Vector2(-35, 8), Vector2(34, 8), Vector2(27, 18), Vector2(-29, 18)]), Color("#344037", 0.24))
	draw_rect(Rect2(-31, -10, 62, 8), Color("#705746"))
	draw_rect(Rect2(-29, -21, 58, 7), Color("#80634d"))
	draw_rect(Rect2(-25, -2, 6, 18), Color("#4b4035"))
	draw_rect(Rect2(19, -2, 6, 18), Color("#4b4035"))
	draw_rect(Rect2(-31, -25, 62, 5), Color("#96775a"))
	draw_line(Vector2(-25, -18), Vector2(25, -18), Color("#c4a17a", 0.55), 1)


func _draw_lamp() -> void:
	draw_line(Vector2(0, 0), Vector2(0, -58), Color("#4d4a3e"), 5.0)
	draw_line(Vector2(0, -58), Vector2(14, -58), Color("#4d4a3e"), 4.0)
	draw_circle(Vector2(15, -56), 7, Color("#e0c58d", 0.82))
	draw_circle(Vector2(15, -56), 16, Color("#e0c58d", 0.12))


func _draw_planter() -> void:
	draw_polygon(PackedVector2Array([Vector2(-28, 8), Vector2(29, 8), Vector2(23, 22), Vector2(-22, 22)]), [Color("#3b4538", 0.25)])
	draw_rect(Rect2(-27, -4, 54, 18), Color("#92745b"))
	draw_rect(Rect2(-30, -8, 60, 6), Color("#b18d6a"))
	draw_line(Vector2(-23, -2), Vector2(23, -2), Color("#d0ad82", 0.65), 1)
	for index in range(5):
		var x := -20.0 + index * 10.0
		var sway := sin(sway_phase * 1.5 + index) * 1.2
		draw_line(Vector2(x, -6), Vector2(x + sway, -21 - (index % 2) * 4), Color("#496449"), 2)
		draw_circle(Vector2(x + sway, -21 - (index % 2) * 4), 5, [Color("#b87972"), Color("#d2b67d"), Color("#8d9b78")][index % 3])
		draw_circle(Vector2(x + sway - 1, -22 - (index % 2) * 4), 1.4, Color("#e7d8b8"))


func _draw_bicycle() -> void:
	var wheel := Color("#343c38")
	draw_circle(Vector2(-24, 2), 17, wheel, false, 2.2)
	draw_circle(Vector2(25, 2), 17, wheel, false, 2.2)
	draw_circle(Vector2(-24, 2), 2, Color("#c1b89f"))
	draw_circle(Vector2(25, 2), 2, Color("#c1b89f"))
	draw_line(Vector2(-24, 2), Vector2(-5, -18), Color("#7d6250"), 3)
	draw_line(Vector2(-5, -18), Vector2(25, 2), Color("#7d6250"), 3)
	draw_line(Vector2(25, 2), Vector2(-24, 2), Color("#7d6250"), 3)
	draw_line(Vector2(-5, -18), Vector2(-10, 2), Color("#7d6250"), 2)
	draw_line(Vector2(-13, -20), Vector2(1, -20), Color("#343c38"), 3)
	draw_line(Vector2(22, -1), Vector2(31, -13), Color("#343c38"), 2)
	draw_line(Vector2(27, -14), Vector2(36, -14), Color("#343c38"), 2)
	draw_line(Vector2(-24, 2), Vector2(-10, 2), Color("#c0a27c", 0.75), 1)


func _draw_noticeboard() -> void:
	draw_rect(Rect2(-31, -1, 7, 42), Color("#54473b"))
	draw_rect(Rect2(24, -1, 7, 42), Color("#54473b"))
	draw_rect(Rect2(-38, -40, 76, 43), Color("#5d4939"))
	draw_rect(Rect2(-33, -35, 66, 32), Color("#b69b76"))
	draw_rect(Rect2(-29, -31, 29, 23), Color("#e3d6b8"))
	draw_rect(Rect2(4, -31, 25, 23), Color("#d9c9a9"))
	draw_line(Vector2(-26, -25), Vector2(-4, -25), Color("#82745e"), 1)
	draw_line(Vector2(-26, -20), Vector2(-8, -20), Color("#82745e"), 1)
	draw_line(Vector2(7, -25), Vector2(25, -25), Color("#82745e"), 1)
	draw_line(Vector2(7, -20), Vector2(22, -20), Color("#82745e"), 1)
	draw_circle(Vector2(-18, -33), 2, Color("#8b6656"))
	draw_circle(Vector2(17, -33), 2, Color("#8b6656"))


func _draw_mailbox() -> void:
	draw_rect(Rect2(-3, -1, 6, 32), Color("#55493d"))
	draw_rect(Rect2(-17, -30, 34, 25), Color("#657b70"))
	draw_rect(Rect2(-20, -34, 40, 7), Color("#879487"))
	draw_rect(Rect2(-10, -20, 20, 3), Color("#343f3b"))
	draw_circle(Vector2(12, -16), 2, Color("#d4c39f"))
	draw_line(Vector2(-14, -5), Vector2(14, -5), Color("#b8c5b3", 0.45), 1)


func _draw_crate() -> void:
	draw_rect(Rect2(-17, -18, 34, 32), Color("#70553f"))
	draw_rect(Rect2(-14, -15, 28, 26), Color("#9a7957"))
	draw_line(Vector2(-14, -14), Vector2(14, 11), Color("#624a38"), 2)
	draw_line(Vector2(14, -14), Vector2(-14, 11), Color("#624a38"), 2)
	draw_line(Vector2(-13, -8), Vector2(13, -8), Color("#c2a17a", 0.5), 1)


func _draw_trash_bin() -> void:
	draw_colored_polygon(PackedVector2Array([Vector2(-15, -18), Vector2(15, -18), Vector2(12, 16), Vector2(-12, 16)]), Color("#596a60"))
	draw_rect(Rect2(-17, -21, 34, 6), Color("#46534d"))
	draw_line(Vector2(-11, -12), Vector2(-9, 10), Color("#b5bca8", 0.45), 1)
	draw_line(Vector2(0, -12), Vector2(0, 10), Color("#b5bca8", 0.35), 1)
	draw_line(Vector2(11, -12), Vector2(9, 10), Color("#b5bca8", 0.45), 1)
	draw_rect(Rect2(-5, -25, 10, 3), Color("#37433e"))


func _draw_awning() -> void:
	var flutter := sin(sway_phase * 1.15) * 1.1
	draw_polygon(PackedVector2Array([Vector2(-43, -8), Vector2(43, -8), Vector2(52, 13 + flutter), Vector2(-52, 13 - flutter)]), [Color("#4c4037")])
	for index in range(5):
		var x := -40.0 + index * 20.0
		var stripe := Color("#a65e50") if index % 2 == 0 else Color("#e0c9a6")
		var edge_flutter := sin(sway_phase * 1.15 + float(index) * 0.65) * 1.0
		draw_colored_polygon(PackedVector2Array([Vector2(x, -8), Vector2(x + 18, -8), Vector2(x + 22, 12 + edge_flutter), Vector2(x + 2, 12 - edge_flutter)]), stripe)
	draw_line(Vector2(-50, 13 - flutter), Vector2(50, 13 + flutter), Color("#5b4639"), 3)


func _draw_flowerbed() -> void:
	_draw_ellipse_radii(Vector2(0, 8), Vector2(52, 17), Color("#344437", 0.22))
	_draw_ellipse_radii(Vector2(0, 0), Vector2(52, 15), Color("#877b66"))
	_draw_ellipse_radii(Vector2(0, -2), Vector2(47, 11), Color("#56694d"))
	for index in range(9):
		var angle := TAU * float(index) / 9.0
		var sway := sin(sway_phase * 1.3 + index) * 1.1
		var flower_position := Vector2(cos(angle) * 34.0 + sway, sin(angle) * 6.0 - 4.0)
		draw_line(flower_position + Vector2(0, 8), flower_position, Color("#9da47c"), 1.5)
		draw_circle(flower_position, 4.2, [Color("#b77c73"), Color("#d1b77f"), Color("#a5ad8a")][index % 3])
		draw_circle(flower_position, 1.5, Color("#e8d8b5"))


func _draw_fence() -> void:
	draw_line(Vector2(-44, -15), Vector2(44, -15), Color("#705743"), 5)
	draw_line(Vector2(-44, -2), Vector2(44, -2), Color("#705743"), 4)
	for index in range(9):
		var x := -42.0 + index * 10.5
		draw_line(Vector2(x, -22), Vector2(x, 9), Color("#8c6d50"), 3)
		draw_colored_polygon(PackedVector2Array([Vector2(x - 3, -20), Vector2(x, -27), Vector2(x + 3, -20)]), Color("#b18a63"))


func _draw_clothesline() -> void:
	var flutter := sin(sway_phase * 2.0) * 2.0
	draw_line(Vector2(-53, 0), Vector2(53, 0), Color("#544b40"), 2)
	draw_line(Vector2(-53, 0), Vector2(-53, -45), Color("#66513f"), 4)
	draw_line(Vector2(53, 0), Vector2(53, -45), Color("#66513f"), 4)
	for index in range(3):
		var x := -35.0 + index * 34.0
		var cloth_color: Color = [Color("#e2d4b8"), Color("#8c9a91"), Color("#b77d70")][index]
		draw_colored_polygon(PackedVector2Array([Vector2(x, 0), Vector2(x + 26, 0), Vector2(x + 25 + flutter, 24), Vector2(x + 2, 23)]), cloth_color)
		draw_line(Vector2(x + 2, 2), Vector2(x + 3, 5), Color("#d7c6a9"), 1)


func _draw_street_sign() -> void:
	draw_line(Vector2(0, 2), Vector2(0, -50), Color("#4b5149"), 4)
	draw_rect(Rect2(-31, -50, 62, 18), Color("#657b70"))
	draw_rect(Rect2(-28, -47, 56, 12), Color("#d6c6a5"))
	draw_line(Vector2(-22, -41), Vector2(22, -41), Color("#817660"), 1)


func _draw_ellipse_radii(center: Vector2, radii: Vector2, color: Color) -> void:
	var points := PackedVector2Array()
	for index in range(20):
		var angle := TAU * float(index) / 20.0
		points.append(center + Vector2(cos(angle) * radii.x, sin(angle) * radii.y))
	draw_colored_polygon(points, color)
