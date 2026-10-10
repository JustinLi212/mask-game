extends CanvasLayer

@onready var start_button: Button = $Control/VBoxContainer/StartButton
@onready var select_level_button: Button = $Control/VBoxContainer/SelectLevelButton
@onready var quit_button: Button = $Control/VBoxContainer/QuitButton

func _ready() -> void:
	start_button.pressed.connect(_on_start_pressed)
	select_level_button.pressed.connect(_on_select_level_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://src/main.tscn")

func _on_select_level_pressed() -> void:
	get_tree().change_scene_to_file("res://src/level_select/level_select.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
