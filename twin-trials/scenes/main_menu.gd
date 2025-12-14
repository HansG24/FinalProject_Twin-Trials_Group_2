extends Control

@onready var main_buttons: VBoxContainer = $MainButtons
@onready var options_panel: Panel = $OptionsPanel
@onready var hover_sound: AudioStreamPlayer2D = $HoverSound
@onready var click_sound: AudioStreamPlayer2D = $ClickSound

func _ready():
	get_tree().paused = false

	main_buttons.visible = true
	options_panel.visible = false

	
	for child in main_buttons.get_children():
		if child is Button:
			
			var hover_callable := Callable(self, "_on_button_hover")
			var click_callable := Callable(self, "_on_button_click")

			if not child.is_connected("mouse_entered", hover_callable):
				child.connect("mouse_entered", hover_callable)
			if not child.is_connected("pressed", click_callable):
				child.connect("pressed", click_callable)


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/cutscene_intro.tscn")


func _on_options_button_pressed() -> void:
	main_buttons.visible = false
	options_panel.visible = true


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/credits.tscn")
	


func _on_button_hover() -> void:
	if hover_sound:
		hover_sound.play()


func _on_button_click() -> void:
	if click_sound:
		click_sound.play()


func _on_back_button_pressed() -> void:
	_ready()
