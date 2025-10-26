extends Button

@onready var line_edit = get_node("../LineEdit")
@onready var label = get_node("../message")


signal get_name(message)

func _ready():
	pressed.connect(_on_pressed) # Connect this button's press

func _on_pressed():
	var name_text = line_edit.text
	print(name_text)
	label.text = name_text
	emit_signal("get_name", name_text)

	# Hide other elements
	get_node("../Button3").visible = false
	get_node("../bg").visible = false
	get_node("../Label2").visible = false
	get_node("../LineEdit").visible = false
	get_tree().change_scene_to_file("res://scenes/ocean/map.tscn")
	queue_free()
