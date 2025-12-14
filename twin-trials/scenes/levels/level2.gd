extends Node2D

func _ready():
	# 🔹 Get the players that already exist in the scene
	var player1 = $Player1
	var player2 = $Player2

	# 🔹 (Optional) Assign scripts if not already attached in the editor
	# player1.set_script(load("res://scripts/player1.gd"))
	# player2.set_script(load("res://scripts/player2.gd"))

	# 🔹 Make sure both are in the "players" group
	player1.add_to_group("players")
	player2.add_to_group("players")

	# 🔹 Setup camera to follow both players
	var camera = $Camera2D
	camera.player1 = player1.get_path()
	camera.player2 = player2.get_path()

	print("✅ Level2 ready: Player1, Player2, and Camera configured.")

	# 🔹 Optional: Game setup call
	GameManager.add_point()
