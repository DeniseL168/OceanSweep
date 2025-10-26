# Sprite Script (attach to each Trash sprite)

extends Sprite2D

var dragging := false
var drag_offset := Vector2.ZERO
@onready var main := get_parent()

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				if get_rect().has_point(to_local(event.position)):
					dragging = true
					drag_offset = event.position - global_position
			else:
				dragging = false

	elif event is InputEventMouseMotion and dragging:
		global_position = event.position - drag_offset

func _process(_delta):
	if dragging and main:
		for container in main.containers:
			if global_position.distance_to(container.global_position) < 50:
				visible = false
				dragging = false
				main.show_random_sprite()
