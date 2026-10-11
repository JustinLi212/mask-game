extends Node


var death_counter: int = 0

var levels: Array[String] = [
	"res://src/levels/level0.tscn",
	"res://src/levels/level1.tscn",
	"res://src/levels/level2.tscn",
]

var current_level_index: int = 0

func load_level(index: int) -> void:
	if index >= 0 and index < levels.size():
		current_level_index = index
		get_tree().change_scene_to_file(levels[current_level_index])
	else:
		print("All levels completed!")

func next_level() -> void:
	load_level(current_level_index + 1)

func restart_level() -> void:
	get_tree().reload_current_scene()
