extends Control

@onready var text_label: Label = $Label
@onready var timer: Timer = $Timer
@onready var music: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var anim_player: AnimationPlayer = $AnimationPlayer

@onready var knight1: AnimatedSprite2D = $Knight1
@onready var knight2: AnimatedSprite2D = $Knight2
@onready var portal: AnimatedSprite2D = $Portal

var lines = [
	"In a realm torn by endless wars, two knights stood firm...",
	"Bound by honor, unaware that fate had chosen them...",
	"To be cast into a world beyond imagination..."
]

var current_line = 0
var animation_played = false

func _ready():
	portal.visible = false
	knight1.play("idle")
	knight2.play("idle")
	text_label.text = ""
	_show_next_line()

func _show_next_line():
	if current_line < lines.size():
		text_label.text = lines[current_line]
		current_line += 1
		timer.start(3.5)
		
		# 🌀 When the 3rd line appears, play the portal animation
		if current_line == 2 and not animation_played:
			animation_played = true
			_play_portal_sequence()
	else:
		_change_to_level1()

func _on_timer_timeout():
	_show_next_line()

func _play_portal_sequence():
	portal.visible = true 
	portal.play("idle")
	anim_player.play("portal_teleport")

func _change_to_level1():
	music.stop()
	get_tree().change_scene_to_file("res://scenes/levels/level1.tscn")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "portal_teleport":
		_change_to_level1()
