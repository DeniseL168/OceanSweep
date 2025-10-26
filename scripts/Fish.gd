extends Sprite2D

var timer := 0.0
var x := 0
var move_interval := 5.0 
var oop := 2.0  # initial delay before moving again (seconds)
const MIN_INTERVAL := 3.0  # minimum delay
const MAX_INTERVAL := 8.0 # maximum delay
const MIN_DISTANCE_FROM_HOOK := 100  # pixels from hook's collision edge

@onready var hook := get_node_or_null("../Hook")  # Adjust path if necessary
@onready var hook_shape_node := hook.get_node_or_null("HookArea2D/CollisionShape2D") if hook else null
@onready var area2d := $Area2D  # Your detection area node

func _ready():
	randomize()
	move_interval = randf_range(MIN_INTERVAL, MAX_INTERVAL)
	_move_to_random_position()

	# Connect the area_entered signal to a handler function
	area2d.area_entered.connect(_on_area_entered)

func _process(delta):
	timer += delta
	if x == 0:
		if timer >= move_interval:
			timer = 0.0
			move_interval = randf_range(MIN_INTERVAL, MAX_INTERVAL)
			_move_to_random_position()
	else:
		if timer >= oop:
			timer = 0.0
			x = 0
			_move_to_random_position()

func _move_to_random_position():
	visible = true
	if hook == null or hook_shape_node == null or hook_shape_node.shape == null:
		global_position = _random_position()
		return

	var shape_center = hook_shape_node.get_global_position()
	var shape = hook_shape_node.shape
	var tries := 0
	var new_pos := Vector2.ZERO

	while tries < 50:
		new_pos = _random_position()
		var dist = _distance_from_shape_edge(new_pos, shape_center, shape)
		if dist >= MIN_DISTANCE_FROM_HOOK:
			global_position = new_pos
			return
		tries += 1

	# Fallback: place to the right of the shape
	global_position = shape_center + Vector2(MIN_DISTANCE_FROM_HOOK + _shape_radius(shape), 0)

func _random_position() -> Vector2:
	return Vector2(
		randf_range(50, get_viewport_rect().size.x - 50),
		randf_range(50, get_viewport_rect().size.y - 50)
	)

func _distance_from_shape_edge(point: Vector2, shape_center: Vector2, shape: Shape2D) -> float:
	var center_to_point = point.distance_to(shape_center)
	var shape_radius = _shape_radius(shape)
	return center_to_point - shape_radius  # Distance from shape **edge**

func _shape_radius(shape: Shape2D) -> float:
	if shape is CircleShape2D:
		return shape.radius
	elif shape is RectangleShape2D:
		# Conservative estimate: furthest point from center
		return max(shape.extents.x, shape.extents.y)
	else:
		return 0.0

func _on_area_entered(area):
	# Check if the area belongs to the hook's Area2D or its children
	if hook != null and (area == hook.get_node("HookArea2D") or area.is_in_group("hook_group")):
		x = 1
		if visible:
			global.score -= 100
			print(global.score)
		visible = false
