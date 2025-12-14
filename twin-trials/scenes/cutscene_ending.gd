extends Control

@onready var anim_player = $AnimationPlayer
@onready var replay_button = $ReplayButton
@onready var quit_button = $QuitButton

func _ready():
	# Play the "youwin" animation when the scene loads
	if anim_player and anim_player.has_animation("youwin"):
		anim_player.play("youwin")

func _on_replay_button_pressed() -> void:
	print("🔁 Replay pressed — restarting at Level 1")
	get_tree().change_scene_to_file("res://scenes/levels/level1.tscn")


func _on_quit_button_pressed() -> void:
	print("🚪 Quit pressed — exiting the game")
	get_tree().quit()
	



func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
