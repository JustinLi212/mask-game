extends StaticBody2D

@export var destroy_delay: float = 2.0
@export var respawn_delay: float = 0.0

@onready var detection_area: Area2D = $DetectionArea
@onready var collision_shape: CollisionShape2D = $FloorCollision
@onready var sprite: Sprite2D = $Sprite2D

var is_triggered: bool = false

func _ready() -> void:
	detection_area.body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body is Player and not is_triggered:
		is_triggered = true
		_start_disappearing()

func _start_disappearing() -> void:
	await get_tree().create_timer(destroy_delay).timeout
	
	if respawn_delay > 0.0:
		_disable_platform()
		await get_tree().create_timer(respawn_delay).timeout
		_enable_platform()
	else:
		queue_free()

func _disable_platform() -> void:
	collision_shape.set_deferred("disabled", true)
	detection_area.get_node("CollisionShape2D").set_deferred("disabled", true)
	hide()

func _enable_platform() -> void:
	collision_shape.set_deferred("disabled", false)
	detection_area.get_node("CollisionShape2D").set_deferred("disabled", false)
	show()
	is_triggered = false
