extends Node

signal level_finish

var death_counter: int = 0

var levels: Array[String] = [
	"res://src/levels/level1.tscn",
	"res://src/levels/level2.tscn",
	"res://src/levels/level3.tscn",
	"res://src/levels/level4.tscn",
	"res://src/levels/level5.tscn",
	"res://src/levels/level6.tscn",
]

var is_paused: bool:
	set(val):
		is_paused = val
		set_pause_state()
var is_on_win_screen: bool:
	set(val):
		is_on_win_screen = val
		set_pause_state()

var current_level_index: int = 1
var current_level: Node2D
var is_in_draw_phase: bool

var last_checkpoint_position: Vector2 = Vector2.ZERO

func set_checkpoint(pos: Vector2) -> void:
	last_checkpoint_position = pos

func load_level(index: int) -> void:
	if index >= 1 and index < levels.size() + 1:
		current_level_index = index
		last_checkpoint_position = Vector2.ZERO
		get_tree().change_scene_to_file.call_deferred(levels[current_level_index - 1])
	else:
		print("All levels completed!")

func next_level() -> void:
	GameTimer.reset_level_timer()
	GameTimer.start_timer()
	load_level(current_level_index+1)

func restart_level() -> void:
	last_checkpoint_position = Vector2.ZERO
	GameTimer.reset_level_timer()
	get_tree().reload_current_scene.call_deferred()

func set_pause_state() -> void:
	get_tree().paused = is_paused
