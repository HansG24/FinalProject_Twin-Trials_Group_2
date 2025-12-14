extends Camera2D

@export var player1: NodePath
@export var player2: NodePath

@export var base_zoom: float = 3.0        # your preferred close zoom
@export var max_extra_zoom: float = 0.12  # tiny zoom out
@export var zoom_distance: float = 600.0  # distance before zoom out
@export var zoom_speed: float = 5.0       # smooth zoom

func _ready():
	# Make sure camera starts at base zoom
	zoom = Vector2(base_zoom, base_zoom)

func _process(delta):
	if not (player1 and player2):
		return

	var p1 = get_node(player1).global_position
	var p2 = get_node(player2).global_position
	var midpoint = (p1 + p2) / 2.0
	position = midpoint   # follow midpoint

	# Distance-based zoom
	var dist = p1.distance_to(p2)
	var zoom_factor = clamp(dist / zoom_distance, 0.0, 1.0)
	var target_zoom = base_zoom + (zoom_factor * max_extra_zoom)

	# Smooth zoom
	var new_zoom = lerp(zoom.x, target_zoom, zoom_speed * delta)
	zoom = Vector2(new_zoom, new_zoom)
