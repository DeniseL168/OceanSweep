extends Node2D

var draggable = false
var is_inside_dropable = false
var body_ref
var offset: Vector2
var initialPos: Vector2

func _process(delta):
	if draggable:
		if Input.is_action_just_pressed("click"):
			initialPos = global_position
			offset = get_global_mouse_position() - global_position
			global.is_dragging = true
			$"../Platform".visible = true
			$"../Platform2".visible = true
			$"../Platform3".visible = true
		elif Input.is_action_pressed("click"):
			global_position = get_global_mouse_position() - offset
		elif Input.is_action_just_released("click"):
			global.is_dragging = false
			var tween = get_tree().create_tween()
			if not is_inside_dropable:
				tween.tween_property(self, "global_position", initialPos, 0.2).set_ease(Tween.EASE_OUT)
	global.is_dragging = false

func _on_area_2d_body_entered(body:StaticBody2D):
	if body.is_in_group("dropable3"):
		is_inside_dropable = true
		body_ref = body
		$"../Platform".visible = false
		$"../Platform2".visible = false
		$"../Platform3".visible = false
		$"../Yippee".visible = true
		$"../Label".visible = false
		$"../ColorRect".visible = false
		$"../ColorRect2".visible = true
		$"../Label2".visible = true
		$"../no".visible = true
		$"../lollipop".visible = false
		global.star += 1

func _on_area_2d_body_exited(body:StaticBody2D):
	if body.is_in_group("dropable3"):
		is_inside_dropable = false

func _on_area_2d_mouse_entered():
	if not global.is_dragging:
		draggable = true
		scale = Vector2(1.25, 1.25)


func _on_area_2d_mouse_exited():
	if not global.is_dragging:
		draggable = false
		scale = Vector2(1, 1)
