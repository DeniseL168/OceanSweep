extends Button

# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	
func _on_pressed():
	get_node("../yes2").visible = false
	get_node("../no2").visible = false
	get_node("../ColorRect").visible = false
	get_node("../Button").visible = false
	get_node("../temp").visible = false
	get_node("../temp2").visible = true
	get_node("../Question2").visible = false
	get_node("../ColorRect").visible = false
	get_node("../97").visible = false
	get_node("../med").visible = true
	self.visible = false

