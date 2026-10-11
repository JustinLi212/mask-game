extends Control

@onready var grid_container: GridContainer = $CenterContainer/GridContainer
@onready var back_button: Button = $"../BackButton"

func _ready() -> void:
	GameTimer.stop_timer()
	GameTimer.reset_timer()
	GameTimer.set_hud_visible(false)
	populate_level_buttons()

func populate_level_buttons() -> void:
	for child in grid_container.get_children():
		child.queue_free()

	for i in range(GameManager.levels.size()):
		var button: Button = Button.new()
		button.text = str(i + 1)
		button.custom_minimum_size = Vector2(100, 100)
		button.add_theme_font_size_override("font_size", 40)
		button.pressed.connect(func(): 
			GameManager.load_level(i + 1)
			GameTimer.start_timer()
			GameTimer.set_hud_visible(true)
		)
		grid_container.add_child(button)
	
	back_button.pressed.connect(_on_back_pressed)

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://src/ui/main_menu/main_menu.tscn")
