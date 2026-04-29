extends Node2D

const GRID_SIZE = 16
const CELL_SIZE = 40

var units = [
	Vector2(2, 2),
	Vector2(5, 5),
	Vector2(8, 3)
]
var selected_unit_index = -1
var is_unit_selected = false

func _ready():
	queue_redraw()

func _draw():
	# рисуем сетку
	for x in range(GRID_SIZE):
		for y in range(GRID_SIZE):
			var rect = Rect2(
				x * CELL_SIZE,
				y * CELL_SIZE,
				CELL_SIZE,
				CELL_SIZE
			)
			draw_rect(rect, Color(0.3, 0.3, 0.3), false)

	# рисуем юнита
for i in range(units.size()):
	var unit = units[i]

	var rect = Rect2(
		unit.x * CELL_SIZE,
		unit.y * CELL_SIZE,
		CELL_SIZE,
		CELL_SIZE
	)

	var color = Color(0.2, 0.8, 0.2)

	# если выбран — подсвечиваем
	if i == selected_unit_index:
		color = Color(0.9, 0.9, 0.2)

	draw_rect(rect, color, true)
func _input(event):
	if event is InputEventMouseButton and event.pressed:
		var mouse_pos = event.position

		var x = int(mouse_pos.x / CELL_SIZE)
		var y = int(mouse_pos.y / CELL_SIZE)

		if x < 0 or x >= GRID_SIZE or y < 0 or y >= GRID_SIZE:
			return

		var clicked = Vector2(x, y)

		# выбор юнита
		if clicked == selected_unit:
			is_unit_selected = true
			print("Юнит выбран")
			return

		# движение
		if is_unit_selected:
			var distance = abs(clicked.x - selected_unit.x) + abs(clicked.y - selected_unit.y)

			if distance == 1:
				selected_unit = clicked
				print("Юнит перемещён в:", clicked)

			is_unit_selected = false
			queue_redraw()
