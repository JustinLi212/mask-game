extends CanvasLayer

@onready var start_button: Button = $Control/VBoxContainer/StartButton
@onready var select_level_button: Button = $Control/VBoxContainer/SelectLevelButton
@onready var settings_button: Button = $Control/VBoxContainer/SettingsButton
@onready var quit_button: Button = $Control/VBoxContainer/QuitButton

@onready var main_menu_screen: VBoxContainer = $Control/VBoxContainer
@onready var settings_screen: Control = $Control/Settings/SettingsMenu

func _ready() -> void:
	get_tree().paused = false
	GameTimer.stop_timer()
	GameTimer.reset_timer()
	GameTimer.set_hud_visible(false)
	
	start_button.pressed.connect(_on_start_pressed)
	select_level_button.pressed.connect(_on_select_level_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	
	settings_screen.back_pressed.connect(_show_main_menu)
	
	_show_main_menu()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and settings_screen.visible:
		_show_main_menu()

func _show_main_menu() -> void:
	main_menu_screen.visible = true
	settings_screen.visible = false

func _show_settings_screen() -> void:
	main_menu_screen.visible = false
	settings_screen.visible = true
	settings_screen.show()

func _on_start_pressed() -> void:
	GameTimer.start_timer()
	GameTimer.set_hud_visible(true)
	GameManager.load_level(1)

func _on_select_level_pressed() -> void:
	get_tree().change_scene_to_file("res://src/ui/level_select/level_select.tscn")

func _on_settings_pressed() -> void:
	_show_settings_screen()

func _on_quit_pressed() -> void:
	get_tree().quit()
