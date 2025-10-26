extends Button


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_pressed():
	get_node("../Button3").visible = true
	get_node("../Label2").visible = true
	get_node("../ColorRect2").visible = true
	get_node("../Label").visible = false
	get_node("../ColorRect").visible = false
	get_node("../no").visible = false
	self.visible = false

