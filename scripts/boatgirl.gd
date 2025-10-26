extends AnimatedSprite2D

@onready var molly2 = get_node_or_null("../molly2")
const TARGET_POS := Vector2(1083, 530)

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		position.x += 100
		print("Sprite position:", position)

		if position.x >= TARGET_POS.x and position.y >= TARGET_POS.y:
			global.pause += 1
			get_tree().change_scene_to_file("res://pause.tscn")
