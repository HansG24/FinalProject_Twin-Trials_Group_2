extends Node

# ------------------------------
# COINS
# ------------------------------
var score := 0         # Total coins collected across all levels
var level_score := 0   # Coins collected in the current level

var score_label: Label
var canvas_layer: CanvasLayer

# ------------------------------
# PAUSE MENU
# ------------------------------
var pause_menu_scene := preload("res://scenes/UI/pause_menu.tscn")
var pause_menu: Control

# ------------------------------
# LOADING SCREEN
# ------------------------------
var loading_screen_scene := preload("res://scenes/UI/loading_screen.tscn") # Must contain ProgressBar node

# ------------------------------
# SCENE TRACKING
# ------------------------------
var last_scene_path := ""

# ------------------------------
# READY
# ------------------------------
func _ready():
	# Rebuild UI when a new scene is loaded
	get_tree().connect("node_added", Callable(self, "_on_scene_loaded"))
	_on_scene_loaded(get_tree().current_scene)

# ------------------------------
# SCENE LOADED
# ------------------------------
func _on_scene_loaded(node):
	if node != get_tree().current_scene:
		return
	level_score = 0
	await get_tree().process_frame
	_setup_ui()

# ------------------------------
# UI SETUP
# ------------------------------
func _setup_ui():
	# Remove old UI
	for child in get_tree().root.get_children():
		if child is CanvasLayer and child.name == "GameUI":
			child.queue_free()

	await get_tree().process_frame

	canvas_layer = CanvasLayer.new()
	canvas_layer.name = "GameUI"
	get_tree().root.add_child(canvas_layer)

	var scene_path := get_tree().current_scene.scene_file_path
	if not ("levels" in scene_path):
		score_label = null
		pause_menu = null
		return

	# UI Container
	var ui_container := HBoxContainer.new()
	ui_container.name = "UIContainer"
	ui_container.position = Vector2(24, 24)
	ui_container.add_theme_constant_override("separation", 30)
	canvas_layer.add_child(ui_container)

	# Coin UI
	var coin_icon := TextureRect.new()
	coin_icon.texture = load("res://assets/sprites/newcoin.png")
	coin_icon.custom_minimum_size = Vector2(24, 24)
	coin_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED

	score_label = Label.new()
	score_label.add_theme_color_override("font_color", Color.WHITE)
	score_label.add_theme_font_size_override("font_size", 22)
	score_label.text = str(score)

	var coin_container := HBoxContainer.new()
	coin_container.add_child(coin_icon)
	coin_container.add_child(score_label)
	ui_container.add_child(coin_container)

	# Pause menu
	pause_menu = pause_menu_scene.instantiate()
	pause_menu.process_mode = Node.PROCESS_MODE_ALWAYS
	pause_menu.hide()
	canvas_layer.add_child(pause_menu)

# ------------------------------
# COIN FUNCTIONS
# ------------------------------
func add_point():
	level_score += 1
	score += 1
	if score_label:
		score_label.text = str(score)

func player_died():
	score -= level_score
	level_score = 0
	if score_label:
		score_label.text = str(score)
	print("Player died — level coins reset")

# ------------------------------
# PAUSE FUNCTIONS
# ------------------------------
func _input(event):
	if event.is_action_pressed("pause") and pause_menu:
		_toggle_pause()

func _toggle_pause():
	var tree := get_tree()
	tree.paused = not tree.paused
	if tree.paused:
		pause_menu.show()
	else:
		pause_menu.hide()


# SIMPLE LEVEL LOADING (FAKE LOADING)
# ------------------------------
func change_level(level_path: String) -> void:
	# Save next level so LoadingScreen can read it
	last_scene_path = level_path

	# Switch immediately to the loading screen scene
	get_tree().change_scene_to_file("res://scenes/UI/loading_screen.tscn")
	
# ------------------------------
# SHOW WARNING LABEL (GODOT 4.4 WORKING)
# ------------------------------
# ------------------------------
# SHOW WARNING LABEL (GODOT 4.4 CORRECT)
# ------------------------------
func show_warning(text: String, duration: float = 2.0, slide_distance: float = 50.0) -> void:
	if not canvas_layer:
		return

	# Create label
	var warning_label := Label.new()
	warning_label.text = text
	warning_label.modulate = Color(1, 0, 0, 1)
	warning_label.add_theme_font_size_override("font_size", 24)

	# Use CENTERED layout (important!)
	warning_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	warning_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER

	# Add first so we can calculate size
	canvas_layer.add_child(warning_label)

	# Properly center by using layout + global position
	var viewport_size := get_viewport().get_visible_rect().size
	warning_label.global_position = viewport_size / 2

	# Animate using tween
	var tween := create_tween()
	tween.tween_property(warning_label, "modulate:a", 0.0, duration)
	tween.tween_property(warning_label, "global_position:y", warning_label.global_position.y - slide_distance, duration)

	tween.finished.connect(
	func():
		if is_instance_valid(warning_label):
			warning_label.queue_free(),
	CONNECT_ONE_SHOT
)
