extends Node2D

var dragging := false
var drag_offset := Vector2.ZERO
var collision_count := 0

@onready var area = $HookArea2D
@onready var sprite = $Sprite2D  # Reference to your child sprite

func _ready():
	area.area_entered.connect(_on_area_entered)

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				if sprite.get_rect().has_point(sprite.to_local(event.position)):
					dragging = true
					drag_offset = event.position - global_position
			else:
				dragging = false
	elif event is InputEventMouseMotion and dragging:
		global_position = event.position - drag_offset

func _on_area_entered(overlapping_area):

	var parent = overlapping_area.get_parent()
	if parent.has_method("hide_sprite"):
		parent.hide_sprite()
