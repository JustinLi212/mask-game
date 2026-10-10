class_name HurtboxComponent
extends Area2D


signal damage_taken(damage: int)


func take_damage(damage: int) -> void:
	print("HurtboxComponent: %s taking %d damage" % [get_parent().name, damage])
	damage_taken.emit(damage)
