extends Node2D

var trash_positions = []

func _ready():
	# Example positions
	trash_positions.append(Vector2(100, 100))
	trash_positions.append(Vector2(200, 150))
	update()  # Triggers _draw()

func _draw():
	for pos in trash_positions:
		draw_circle(pos, 10, Color(1, 0, 0))  # Red debug circle
