extends Button

# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	
func _on_pressed():
	get_node("../no").visible = false
	get_node("../no2").visible = true
	get_node("../Question2").visible = true
	get_node("../Question").visible = false
	get_node("../yes2").visible = true
	self.visible = false
	global.star += 1
