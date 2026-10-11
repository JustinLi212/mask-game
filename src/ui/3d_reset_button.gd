extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _process(delta: float) -> void:
	rotate_y(PI/2 * delta)

func press() -> void:
	animation_player.play("press")
