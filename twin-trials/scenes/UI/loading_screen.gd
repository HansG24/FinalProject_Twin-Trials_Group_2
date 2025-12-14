extends Control

@onready var progress_bar: ProgressBar = $ProgressBar

func _ready():
	progress_bar.value = 0
	_fake_loading()

func _fake_loading():
	var tween = get_tree().create_tween()
	tween.tween_property(progress_bar, "value", 100, 2.0) # 2-second fake load
	tween.finished.connect(_load_next_level)

func _load_next_level():
	# Pull next scene from GameManager
	var next_scene = GameManager.last_scene_path

	if next_scene == "" or next_scene == null:
		push_error("No next level set in GameManager!")
		return

	get_tree().change_scene_to_file(next_scene)
