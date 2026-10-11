extends CanvasLayer

@onready var resume_button: TextureButton = $Control/VBoxContainer/ResumeButton
@onready var restart_button: TextureButton = $Control/VBoxContainer/RestartButton
@onready var settings_button: TextureButton = $Control/VBoxContainer/SettingsButton
@onready var main_menu_button: TextureButton = $Control/VBoxContainer/MainMenuButton
@onready var quit_button: TextureButton = $Control/VBoxContainer/QuitButton
@onready var label: TextureRect = $Control/Label

@onready var pause_screen: VBoxContainer = $Control/VBoxContainer
@onready var settings_screen: Control = $Control/Settings/SettingsMenu

func _ready() -> void:
	hide()
	get_tree().paused = false
	
	resume_button.pressed.connect(_on_resume_pressed)
	restart_button.pressed.connect(_on_restart_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	
	settings_screen.back_pressed.connect(_show_pause_screen)
		
	_show_pause_screen()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if visible and settings_screen.visible:
			_show_pause_screen()
		else:
			toggle_pause()

func toggle_pause() -> void:
	var new_pause_state: bool = !get_tree().paused
	get_tree().paused = new_pause_state
	visible = new_pause_state
	
	if visible:
		_show_pause_screen()

func _show_pause_screen() -> void:
	pause_screen.visible = true
	settings_screen.visible = false

func _show_settings_screen() -> void:
	pause_screen.visible = false
	settings_screen.visible = true
	settings_screen.show()
	print(settings_screen.visible)

func _on_resume_pressed() -> void:
	toggle_pause()

func _on_restart_pressed() -> void:
	get_tree().paused = false
	GameManager.restart_level()

func _on_settings_pressed() -> void:
	_show_settings_screen()

func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://src/ui/main_menu/main_menu.tscn")

func _on_quit_pressed() -> void:
	get_tree().paused = false
	get_tree().quit()
