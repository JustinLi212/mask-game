extends CanvasLayer

@onready var resume_button: Button = $Control/VBoxContainer/ResumeButton
@onready var restart_button: Button = $Control/VBoxContainer/RestartButton
@onready var main_menu_button: Button = $Control/VBoxContainer/MainMenuButton
@onready var quit_button: Button = $Control/VBoxContainer/QuitButton

func _ready() -> void:
	hide()
	get_tree().paused = false
	resume_button.pressed.connect(_on_resume_pressed)
	restart_button.pressed.connect(_on_restart_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		print("Toggling pause")
		toggle_pause()

func toggle_pause() -> void:
	var current_state = get_tree().paused
	get_tree().paused = !current_state
	visible = !current_state

func _on_resume_pressed() -> void:
	toggle_pause()

func _on_restart_pressed() -> void:
	GameManager.restart_level()

func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://src/main_menu/main_menu.tscn")

func _on_quit_pressed() -> void:
	get_tree().paused = false
	get_tree().quit()
