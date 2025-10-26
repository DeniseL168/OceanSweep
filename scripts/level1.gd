extends Button




func _on_pressed():
	global.gender += 1
	get_node("../Button3").visible = true
	get_node("../bg").visible = true
	get_node("../Label2").visible = true
	get_node("../LineEdit").visible = true
	pass # Replace with function body.
