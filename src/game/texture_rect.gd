extends TextureRect

@export var max_ink := 10000
@export var ink_remaining := 10000

var drawing: bool = false
var last_draw_pos: Vector2
var brush_size: int = 10
var brush_icon = preload("uid://vwjkm045q7vc")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup_texture()


func setup_texture() -> void:
	texture = DrawableTexture2D.new()
	texture.setup(1280, 1280, DrawableTexture2D.DRAWABLE_FORMAT_RGBA8, Color.TRANSPARENT)

func _on_gui_input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		# Mouse click/unclick - start/stop drawing.
		if event.pressed and ink_remaining > 0:
			drawing = true
			last_draw_pos = event.position
		else:
			drawing = false
		
	if event is InputEventMouseMotion and drawing:
		if ink_remaining <= 0:
			drawing = false
			return
		
		var draw_pos: Vector2 = last_draw_pos
		for pixel in Geometry2D.bresenham_line(draw_pos, event.position):
			if ink_remaining <= 0:
				drawing = false;
				break
			
			@warning_ignore("integer_division")	# can it not do that
			var rect = Rect2(
					pixel.x - brush_size / 2, 
					pixel.y - brush_size / 2, 
					brush_size, 
					brush_size
				)
			texture.blit_rect(rect, brush_icon, Color())
			ink_remaining -= 1
			print(ink_remaining)
		last_draw_pos = event.position
