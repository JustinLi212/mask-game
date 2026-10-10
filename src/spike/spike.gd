extends Node2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if (!body.is_in_group("player") or !body.has_method("handle_death")):
		return
	
	body.handle_death()
