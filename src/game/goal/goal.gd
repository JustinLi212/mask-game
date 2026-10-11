extends Area2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		set_deferred("monitoring", false)
		print("triggered goal")
		GameManager.level_finish.emit()
		#GameManager.next_level()
