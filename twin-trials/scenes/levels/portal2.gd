extends Area2D

@export var next_level_path: String = "res://scenes/levels/level_3.tscn"
@export var total_coins_in_level: int = 20
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var players_in_portal: Array[String] = []

func _ready() -> void:
	if sprite:
		if sprite.sprite_frames.has_animation("idle"):
			sprite.play("idle")

	# ✅ Connect the signals manually (works even if not connected in editor)
	if not is_connected("body_entered", Callable(self, "_on_body_entered")):
		connect("body_entered", Callable(self, "_on_body_entered"))
	if not is_connected("body_exited", Callable(self, "_on_body_exited")):
		connect("body_exited", Callable(self, "_on_body_exited"))

func _on_body_entered(body: Node) -> void:
	if body is CharacterBody2D and (body.name == "Player1" or body.name == "Player2"):
		if not players_in_portal.has(body.name):
			players_in_portal.append(body.name)
			print(body.name, "entered portal")

		# Both players are inside → check coins
		if "Player1" in players_in_portal and "Player2" in players_in_portal:
			if GameManager.score >= total_coins_in_level:
				print("✅ Both players inside portal AND all coins collected! Changing scene...")
				
				if sprite and sprite.sprite_frames.has_animation("activate"):
					sprite.play("activate")

				await get_tree().create_timer(0.5).timeout
				GameManager.change_level(next_level_path)

			else:
				print("⚠️ Not enough coins! Collected:", GameManager.level_score, "/", total_coins_in_level)

				# WARNING POPUP HERE
				GameManager.show_warning(
					"Not enough coins! (" + str(GameManager.level_score) + "/" + str(total_coins_in_level) + ")"
				)


func _on_body_exited(body: Node) -> void:
	if body.name in players_in_portal:
		players_in_portal.erase(body.name)
		print(body.name, "left portal")
