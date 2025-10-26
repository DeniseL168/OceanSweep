extends Area2D

@onready var main := get_tree().root.get_node("Player") 

func _ready():
	connect("area_entered", Callable(self, "_on_area_entered"))

func _on_area_entered(area):
	var sprite_node = area.get_parent()
	if sprite_node == main.current_sprite:
		main.current_sprite.visible = false
		main.sprite_dropped(main.current_sprite.name, get_parent())

