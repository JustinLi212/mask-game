extends Area2D


func _ready() -> void:
	# Connect the body_entered signal via code or the Node panel
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		# Disable monitoring to prevent triggering multiple times
		set_deferred("monitoring", false)
		GameManager.next_level()
