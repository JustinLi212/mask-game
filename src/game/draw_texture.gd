extends TextureRect


@export var max_ink := 1000:
	set(value):
		max_ink = value
		if ink_bar:
			ink_bar.max_value = max_ink

@onready var ink_remaining:
	set(value):
		ink_remaining = clampi(value, 0, max_ink)
		if ink_bar:
			ink_bar.value = ink_remaining
			
@export var max_history := 50

var colors: Dictionary[String, Color] = {
	"black": Color.BLACK,
	"red": Color(1.0, 0.0, 0.0, 1.0),
	"blue": Color(0.0, 0.0, 1.0, 1.0)
}

var drawing: bool = false
var last_draw_pos: Vector2
var brush_size: int = 10
var brush_icon = preload("uid://vwjkm045q7vc")
var brush_color = colors.black
var history: Array[Dictionary] = []

var ink_bar_color_tween: Tween
var ink_bar_amount_tween: Tween

@onready var ink_bar: TextureProgressBar = $"../InkBar"
@onready var undo_button: TextureButton = $"../HBoxContainer/UndoButton"

func _ready() -> void:
	setup_texture()
	if ink_bar:
		ink_bar.max_value = max_ink
		ink_remaining = max_ink
		ink_bar.value = ink_remaining
		print("InkBar debug: visible_in_tree=", ink_bar.is_visible_in_tree(), " position=", ink_bar.global_position, " size=", ink_bar.size)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("black"):
		change_to_color(colors.black)
	if event.is_action_pressed("red"):
		change_to_color(colors.red)
	if event.is_action_pressed("blue"):
		change_to_color(colors.blue)
	if event.is_action_pressed("undo"):
		undo_line()


func setup_texture() -> void:
	texture = DrawableTexture2D.new()
	texture.setup(1280, 1280, DrawableTexture2D.DRAWABLE_FORMAT_RGBA8, Color.TRANSPARENT)


func _on_gui_input(event):
	if not GameManager.is_in_draw_phase:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		# Mouse click/unclick - start/stop drawing.
		if event.pressed and ink_remaining > 0:
			save_line()
			drawing = true
			last_draw_pos = event.position
		else: 
			drawing = false
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
		if event.pressed:
			drawing = false
	if event is InputEventMouseMotion and drawing:
		if ink_remaining <= 0:
			drawing = false
			return
			
		var draw_pos: Vector2 = last_draw_pos
		for pixel in Geometry2D.bresenham_line(draw_pos, event.position):
			if ink_remaining <= 0:
				drawing = false
				break
			
			@warning_ignore("integer_division")
			var rect = Rect2(
					pixel.x - brush_size / 2, 
					pixel.y - brush_size / 2, 
					brush_size, 
					brush_size
				)
			if drawing:
				texture.blit_rect(rect, brush_icon, brush_color)
				ink_remaining -= 1
		
		last_draw_pos = event.position

	
func _on_black_button_pressed() -> void:
	change_to_color(colors.black)


func _on_red_button_pressed() -> void:
	brush_color = colors.red
	change_to_color(colors.red)


func _on_blue_button_pressed() -> void:
	change_to_color(colors.blue)


func change_to_color(color: Color) -> void:
	brush_color = color
	if ink_bar_color_tween and ink_bar_color_tween.is_running():
		ink_bar_color_tween.kill()
	ink_bar_color_tween = create_tween()
	ink_bar_color_tween.tween_property(ink_bar, "tint_progress", color, 0.3)

func save_line():
	var line: Image = texture.get_image()
	history.append({
		"image": line,
		"ink": ink_remaining
	})
	
	if history.size() > max_history:
		history.pop_front()
	
func undo_line():
	undo_button.release_focus()
	if history.is_empty():
		return
	
	drawing = false
	
	var state = history.pop_back()
	var image: Image = state.image

	ink_remaining = state.ink
	
	var restore := DrawableTexture2D.new()
	restore.setup(image.get_width(), image.get_height(), DrawableTexture2D.DRAWABLE_FORMAT_RGBA8, Color.TRANSPARENT)
	var brush := ImageTexture.create_from_image(image)
	restore.blit_rect(Rect2i(0,0, image.get_width(), image.get_height()), brush)
	texture = restore
