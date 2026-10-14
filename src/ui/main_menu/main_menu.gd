extends CanvasLayer

@onready var start_button: Button = $Control/VBoxContainer/StartButton
@onready var select_level_button: Button = $Control/VBoxContainer/SelectLevelButton
@onready var settings_button: Button = $Control/VBoxContainer/SettingsButton
@onready var quit_button: Button = $Control/VBoxContainer/QuitButton
@onready var main_menu_screen: VBoxContainer = $Control/VBoxContainer
@onready var settings_screen: Control = $Control/Settings/SettingsMenu
@onready var title: TextureRect = $Control/Title
@onready var thankyou_brandon: Label = $Notes/ThankyouBrandon
@onready var squish: Label = $Notes/Squish

func _ready() -> void:
	GameManager.is_in_draw_phase = false
	get_tree().paused = false
	GameTimer.stop_timer()
	GameTimer.reset_timer()
	GameTimer.set_hud_visible(false)
	
	start_button.pressed.connect(_on_start_pressed)
	select_level_button.pressed.connect(_on_select_level_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	
	settings_screen.back_pressed.connect(_show_main_menu)
	if AudioManager.current_music != "main_menu":
		AudioManager.play_music("main_menu")
	AudioManager.stop_voiceline()
	_show_main_menu()
	
	pulse(title)
	var tween = create_tween()
	tween.tween_property(thankyou_brandon, "rotation", 360.0, 100.0).as_relative()
	
	pulse(squish)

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
	spin(start_button)
	await get_tree().create_timer(1).timeout
	GameManager.load_level(1)

func _on_select_level_pressed() -> void:
	get_tree().change_scene_to_file("res://src/ui/level_select/level_select.tscn")

func _on_settings_pressed() -> void:
	_show_settings_screen()

func _on_quit_pressed() -> void:
	get_tree().quit()
	
func pulse(item):
	var tween = create_tween().set_loops()
	tween.tween_property(item, "scale", Vector2(1.1, 1.1), 0.4).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(item, "scale", Vector2(1.0, 1.0), 0.4).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)

func spin(item):
	var tween = create_tween().set_loops()
	tween.tween_property(item, "offset_transform_rotation", 360.0, 20.0).as_relative()
