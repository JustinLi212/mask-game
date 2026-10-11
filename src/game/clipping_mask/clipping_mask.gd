extends NinePatchRect


var moving: bool = false
var mouse_offset: Vector2

var resizing: bool = false
var resize_start: Vector2
var start_size: Vector2

@export var max_area: float = 120 * 120

@onready var margin_container: MarginContainer = $MarginContainer


func _on_move_handle_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				mouse_offset = get_global_mouse_position() - global_position
				moving = true
			else:
				moving = false
	if event is InputEventMouseMotion and moving:
		global_position = get_global_mouse_position() - mouse_offset
		
		var vis_rect: Rect2 = get_window().get_visible_rect()
		global_position.x = clampf(global_position.x, 0, vis_rect.size.x - size.x)
		global_position.y = clampf(global_position.y, 0, vis_rect.size.y - size.y)


func _on_resize_handle_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				resize_start = get_global_mouse_position()
				start_size = size
				resizing = true
			else:
				resizing = false
	if event is InputEventMouseMotion and resizing:
		size = start_size + get_global_mouse_position() - resize_start
		
		var vis_rect: Rect2 = get_window().get_visible_rect()
		size.x = clampf(size.x, 0, vis_rect.size.x - global_position.x)
		size.y = clampf(size.y, 0, vis_rect.size.y - global_position.y)
		
		if size.x * size.y > max_area:
			size.x = clampf(size.x, 0, max_area / size.y)
			size.y = clampf(size.y, 0, max_area / size.x)
