extends Sprite2D

@export var rot_speed: float = 100

func _process(delta: float) -> void:
	rotation_degrees += rot_speed * delta
