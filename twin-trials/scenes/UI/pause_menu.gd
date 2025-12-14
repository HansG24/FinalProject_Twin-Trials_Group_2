extends Control
class_name PauseMenu   # optional, helps GameManager recognize it

@onready var resume_button: Button = $MarginContainer/VBoxContainer/Resume
@onready var quit_button: Button = $MarginContainer/VBoxContainer/Quit

func _ready():
	visible = false
	
	process_mode = Node.PROCESS_MODE_ALWAYS 
	resume_button.pressed.connect(Callable(self, "_on_resume_pressed"))
	quit_button.pressed.connect(Callable(self, "_on_quit_pressed"))

func _on_resume_pressed():
	get_tree().paused = false
	hide()

func _on_quit_pressed():
	get_tree().paused = false
	hide()
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")

func toggle_pause():
	if get_tree().paused:
		get_tree().paused = false
		hide()
	else:
		get_tree().paused = true
		show()
		resume_button.grab_focus() # optional for keyboard/controller navigation
