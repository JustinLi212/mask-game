class_name ClippingMask
extends NinePatchRect

@export var movable: bool = true:
	set(val):
		movable = val
		if not selection_arrow:
			return
		if selection_arrow_tween and selection_arrow_tween.is_running():
			selection_arrow_tween.kill()
		selection_arrow_tween = create_tween()
		var a_val: float = 1.0 if movable else 0.0
		selection_arrow_tween.tween_property(selection_arrow, "modulate:a", a_val, 0.2)
		if move_handle:
			move_handle.mouse_filter = Control.MOUSE_FILTER_STOP if movable else Control.MOUSE_FILTER_IGNORE
@export var scalable: bool = true:
	set(val):
		scalable = val
		if resize_handle:
			resize_handle.mouse_filter = Control.MOUSE_FILTER_STOP if scalable else Control.MOUSE_FILTER_IGNORE

@onready var original_movable = movable
@onready var original_scalable = scalable
@onready var reveal_phase: Node2D = $"../../../RevealPhase"

var selection_arrow_tween: Tween

var moving: bool = false
var mouse_offset: Vector2

var resizing: bool = false
var resize_start: Vector2
var start_size: Vector2

var original_position: Vector2

var clipping_mask_copy: ColorRect
var is_copy: bool = false
const MASK = preload("res://src/game/clipping_mask/mask.tscn")

@export var max_area: float = 120 * 120

@onready var margin_container: MarginContainer = $MarginContainer
@onready var selection_arrow: TextureRect = $MarginContainer/CenterContainer/SelectionArrow
@onready var move_handle: Control = $MarginContainer/MoveHandle
@onready var resize_handle: Control = $ResizeHandle


func _ready() -> void:
	selection_arrow.visible = movable
	move_handle.mouse_filter = Control.MOUSE_FILTER_STOP if movable else Control.MOUSE_FILTER_IGNORE
	resize_handle.mouse_filter = Control.MOUSE_FILTER_STOP if scalable else Control.MOUSE_FILTER_IGNORE

func make_copy():
	print("attempted to make copy")
	clipping_mask_copy = MASK.instantiate()
	reveal_phase.add_child(clipping_mask_copy)
	
	clipping_mask_copy.size = size

	var camera := get_viewport().get_camera_2d()
	if camera == null:
		push_warning("No active Camera2D found")
		return

	# Center of the original UI mask in screen coordinates.
	var screen_center = get_global_transform_with_canvas() * (size / 2.0)

	# Convert screen coordinates into world coordinates.
	var world_center = camera.get_global_mouse_position() # Replace below
	world_center = camera.get_canvas_transform().affine_inverse() * screen_center

	# Center the copy on that world position.
	clipping_mask_copy.position = reveal_phase.to_local(world_center) - size / 2.0
	
	print("Mask instantiated: ", clipping_mask_copy)
	print("Parent: ", clipping_mask_copy.get_parent())

func reset() -> void:
	if clipping_mask_copy:
		clipping_mask_copy.queue_free()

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
