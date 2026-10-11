class_name Door
extends StaticBody2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var door_area: Area2D = $DoorArea

func _ready() -> void:
	door_area.area_entered.connect(_on_door_area_entered)

func _on_door_area_entered(area: Area2D) -> void:
	if area is Key:
		var tween = create_tween().set_parallel()
		tween.tween_property(self, "modulate:a", 0.0, 1.0)
		tween.tween_property(area, "modulate:a", 0.0, 1.0)
		tween.tween_callback(func():
			area.queue_free.call_deferred()
			self.queue_free.call_deferred())
		collision_shape_2d.set_deferred("disabled", true)
		
