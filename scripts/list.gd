extends Node

var x := 0  # current index

func _ready():
	show_current_list()

func show_current_list():
	# Hide all lists + Sort
	for i in range(1, 11):
		var list_node = get_node_or_null("List%d" % i)
		if list_node:
			list_node.visible = false

	var sort_visible_node = get_node_or_null("Sort")
	if sort_visible_node:
		sort_visible_node.visible = false

	# Show current based on x
	if x >= 0 and x < 10:
		var current_list = get_node_or_null("List%d" % (x + 1))
		if current_list:
			current_list.visible = true
	elif x == 10:
		var sort_show_node = get_node_or_null("Sort")
		if sort_show_node:
			sort_show_node.visible = true


func button1_pressed():
	# Move forward
	if x < 10:
		x += 1
		show_current_list()
	else:
		get_tree().change_scene_to_file("res://scenes/ocean/sort.tscn")

func button2_pressed():
	# Move backward
	if x > 0:
		x -= 1
		show_current_list()
