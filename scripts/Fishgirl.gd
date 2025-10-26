extends Sprite2D

@onready var fishgirl2 = get_node("../Fishgirl2")
@onready var fishgirl = get_node("../Fishgirl")

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		fishgirl.visible = true
		fishgirl2.visible = false
		position.x += 10
		print("Sprite position:", position)

