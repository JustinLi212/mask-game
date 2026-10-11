@tool
class_name Door
extends StaticBody2D

@onready var door_block: NinePatchRect = $"../DoorBlock"
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var door_area: Area2D = $DoorArea

func _ready() -> void:
	door_area.area_entered.connect(_on_door_area_entered)


func _process(_delta: float) -> void:
	door_block.scale = Vector2.ONE / get_parent().scale
	door_block.size = Vector2(100, 100) * get_parent().scale
	door_block.position = -door_block.size / 2.0


func _on_door_area_entered(area: Area2D) -> void:
	if area is Key:
		var tween = create_tween().set_parallel()
		tween.tween_property(self, "modulate:a", 0.0, 1.0)
		tween.tween_property(area, "modulate:a", 0.0, 1.0)
		collision_shape_2d.set_deferred("disabled", true)


func reset() -> void:
	modulate.a = 1.0
	collision_shape_2d.set_deferred("disabled", false)
