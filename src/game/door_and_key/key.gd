class_name Key
extends Area2D

var player: Player
var following: bool = false

@onready var icon: AnimatedSprite2D = $Icon

func _process(delta: float) -> void:
	icon.scale.x = sin(Time.get_ticks_msec() / 1000.0) 
	icon.play("default")
	if following:
		global_position = global_position.lerp(player.global_position, delta * 4)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		player = body
		following = true
