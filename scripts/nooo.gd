extends Button

# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	
func _on_pressed():
	get_node("../Button").visible = true
	get_node("../Bg").visible = true
	get_node("../Congrats").visible = true
	get_node("../Button2").visible = true
	get_node("../Label2").visible = false
	get_node("../ColorRect2").visible = false
	
	self.visible = false
	if global.star <= 2:
		get_node("../1star").visible = true
	elif global.star > 2  and global.star < 6:
		get_node("../2stars").visible = true
	elif global.star >= 6:
		get_node("../3stars").visible = true
