extends Button

# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	
func _on_pressed():
	get_node("../ColorRect").visible = false
	get_node("../Button").visible = false
	get_node("../temp").visible = false
	get_node("../temp2").visible = true
	get_node("../Question").visible = false
	get_node("../ColorRect").visible = false
	get_node("../yes").visible = false
	get_node("../97").visible = false
	global.star += 1
	self.visible = false
