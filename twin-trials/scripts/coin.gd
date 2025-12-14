extends Area2D

@onready var animation_player = $AnimationPlayer


func _on_body_entered(body):
	if body.is_in_group("players"):
		GameManager.add_point()
		if animation_player:
			animation_player.play("pickup")
		# Wait for animation to finish before removing the coin
		await animation_player.animation_finished
		queue_free()
