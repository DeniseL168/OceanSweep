extends Node2D

@onready var sprites = [
	$Trash,
	$Trash2,
	$Trash3,
	$Trash4,
	$Trash5,
	$Trash6,
	$Trash7,
	$Trash8,
	$Trash9,
	$Trash10,
	$Trash11,
	$Trash12,
	$Trash13,
	$Fish,
	$Turtle
]

@onready var containers = [
	$Cigarcontain,
	$Plasticcontain,
	$Glasscontain,
	$Metalcontain,
	$Cupcontain,
	$Fishcontain
]

@onready var score_label = $ScoreLabel
var current_sprite: Sprite2D = null
var original_position := Vector2(602, 520)

var sprite_to_var = {
	"Trash2": "cigar",
	"Trash": "bottle",
	"Trash3": "paperbag",
	"Trash4": "jug",
	"Trash5": "greenbag",
	"Trash6": "foamcup",
	"Trash7": "fork",
	"Trash8": "plasticbag",
	"Trash9": "glass",
	"Trash10": "pinkbag",
	"Trash11": "straw",
	"Trash12": "wrapper",
	"Trash13": "can",
	"Fish" : "fish",
	"Turtle" : "turtle"
}

var correct_container_for_sprite = {
	"Trash2": "Cigarcontain",
	"Trash": "Plasticcontain",
	"Trash3": "Cigarcontain",
	"Trash4": "Plasticcontain",
	"Trash5": "Plasticcontain",
	"Trash6": "Cupcontain",
	"Trash7": "Cupcontain",
	"Trash8": "Plasticcontain",
	"Trash9": "Glasscontain",
	"Trash10": "Plasticcontain",
	"Trash11": "Plasticcontain",
	"Trash12": "Metalcontain",
	"Trash13": "Metalcontain",
	"Fish": "Fishcontain",
	"Turtle": "Fishcontain"
}

func _ready():
	if global.cigar > 5:
		global.cigar -= 5
		global.bottle -= 5
		global.paperbag -= 5
		global.jug -= 5
		global.greenbag -= 5
		global.foamcup -= 5
		global.fork -= 5
		global.plasticbag -= 5
		global.glass -= 5
		global.pinkbag -= 5
		global.straw -= 5
		global.wrapper -= 5
		global.can -= 5
	elif global.cigar > 10: 
		global.cigar -= 10
		global.bottle -= 10
		global.paperbag -= 10
		global.jug -= 10
		global.greenbag -= 10
		global.foamcup -= 10
		global.fork -= 10
		global.plasticbag -= 10
		global.glass -= 10
		global.pinkbag -= 10
		global.straw -= 10
		global.wrapper -= 10
		global.can -= 10
	
	randomize()
	show_random_sprite()
	update_score_label()
	start_timer()

func start_timer():
	await get_tree().create_timer(60).timeout
	global.pause += 1
	get_tree().change_scene_to_file("res://scenes/pause.tscn")

func show_random_sprite():
	var available_sprites = []
	for sprite in sprites:
		var var_name = sprite_to_var.get(sprite.name, "")
		if var_name != "" and global.get(var_name) > 0:
			available_sprites.append(sprite)

	if available_sprites.size() == 0:
		print("All trash sorted!")
		global.pause += 1
		get_tree().change_scene_to_file("res://scenes/pause.tscn")
		return

	for sprite in sprites:
		sprite.visible = false

	var random_index = randi() % available_sprites.size()
	current_sprite = available_sprites[random_index]
	current_sprite.visible = true
	current_sprite.global_position = original_position

func update_score_label():
	score_label.text = "Score: " + str(global.score)

func sprite_dropped(sprite_name: String, container_node: Node) -> void:
	if sprite_to_var.has(sprite_name):
		var var_name = sprite_to_var[sprite_name]
		global.set(var_name, global.get(var_name) - 1)
		print("%s moved: %d remaining" % [sprite_name, global.get(var_name)])
		
		# Compare parent container's name
		var container_name = container_node.name
		if correct_container_for_sprite.get(sprite_name, "") != container_name:
			global.score -= 10
			$Subtract.global_position = container_node.global_position + Vector2(0, -30)
			$Subtract.visible = true
			await get_tree().create_timer(0.5).timeout 
			$Subtract.visible = false
			print("Wrong container for %s! -10 points" % sprite_name)
		else:
			global.score += 10
			$Add.global_position = container_node.global_position + Vector2(0, -30)
			$Add.visible = true
			await get_tree().create_timer(0.5).timeout 
			$Add.visible = false

		
		update_score_label()
	show_random_sprite()
