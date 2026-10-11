extends Node2D

@export var rot_speed: float = 100
@export var follow_speed: float = 10
@onready var sprite_2d: AnimatedSprite2D = $Path2D/PathFollow2D/HitboxComponent/Sprite2D
@onready var path_follow_2d: PathFollow2D = $Path2D/PathFollow2D

func _process(delta: float) -> void:
	sprite_2d.rotation_degrees += rot_speed * delta
	path_follow_2d.progress += follow_speed * delta
