extends Control

@onready var grid_container: GridContainer = $CenterContainer/GridContainer
@onready var back_button: Button = $"../BackButton"
@export var texture: Texture2D
@onready var label: Button = $"../Label"

func _ready() -> void:
	GameTimer.stop_timer()
	GameTimer.reset_timer()
	GameTimer.set_hud_visible(false)
	if AudioManager.current_music != "main_menu":
		AudioManager.play_music("main_menu")
	AudioManager.stop_voiceline()
	populate_level_buttons()
	spin(label)

func spin(item):
	var tween = create_tween().set_loops()
	tween.tween_property(item, "rotation_degrees", 360.0, 2.0).as_relative()


func populate_level_buttons() -> void:
	for child in grid_container.get_children():
		child.queue_free()

	for i in range(GameManager.levels.size()):
		var button : TextureButton = TextureButton.new()
		var label : Label = Label.new()
		
		label.text = str(i+1)
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.add_theme_color_override("font_color", Color())
		label.add_theme_font_size_override("font_size", 50)
		button.add_child(label)
		
		button.texture_normal = texture
		
		#var button: Button = Button.new()
		#button.text = str(i + 1)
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


func _on_label_pressed() -> void:
	var new_label = Label.new()
	new_label.text = "Brandon is so coOL"
	new_label.add_theme_color_override("font_color", Color(255, 0, 0))
	new_label.add_theme_font_size_override("font_size", 40)
	new_label.pivot_offset_ratio = Vector2(0.5, 0.5)
	new_label.position = Vector2(randf_range(110, 1100), randf_range(-50, 650))
	self.add_child(new_label)
	spin(new_label)
