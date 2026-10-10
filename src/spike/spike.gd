extends Node2D

func _on_body_entered(body: Node2D) -> void:
	print("Something touched goal: ", body.name) # Debug print
	if body is Player:
		set_deferred("monitoring", false)
		print("triggered goal")
		GameManager.next_level()
