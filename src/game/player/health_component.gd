class_name HealthComponent
extends Node

signal entity_died

var max_health: int = 1
var current_health: int = max_health


func take_damage(damage: int) -> void:
	print("HealthComponent: %s takes %d damage" % [get_parent().name, damage])
	current_health = clampi(0, current_health - damage, max_health)
	print("New health: %d" % current_health)
	
	if current_health <= 0:
		entity_died.emit()
