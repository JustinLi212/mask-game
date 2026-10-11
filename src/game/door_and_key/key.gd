class_name Key
extends Area2D

var player: Player
var following: bool = false
var original_position: Vector2

@onready var icon: AnimatedSprite2D = $Icon

func _ready() -> void:
	original_position = position

func _process(delta: float) -> void:
	icon.scale.x = sin(Time.get_ticks_msec() / 1000.0 / 2.0) 
	if following:
		global_position = global_position.lerp(player.global_position, delta * 4)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		player = body
		player.has_key = true
		following = true
		top_level = true
		AudioManager.play_squish()


func reset() -> void:
	print("Resetting key")
	modulate.a = 1.0
	position = original_position
	following = false
	top_level = false
	if player: player.has_key = false
