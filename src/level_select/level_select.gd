extends Control

@onready var grid_container: GridContainer = $CenterContainer/GridContainer

func _ready() -> void:
	populate_level_buttons()

func populate_level_buttons() -> void:
	for child in grid_container.get_children():
		child.queue_free()

	for i in range(GameManager.levels.size()):
		var button: Button = Button.new()
		button.text = str(i + 1)
		button.custom_minimum_size = Vector2(100, 100)
		button.add_theme_font_size_override("font_size", 40)
		button.pressed.connect(func(): GameManager.load_level(i))
		grid_container.add_child(button)
