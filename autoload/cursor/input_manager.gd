extends CanvasLayer

var cursor_size := Vector2i()
var hotspots: Dictionary[String, Vector2] = {
	"mouse": Vector2(0, 0),
	"brush": Vector2(0, 45),
}

var cursor_images: Dictionary[String, Image] = {
	"mouse": preload("uid://cpuepat83sg7s").get_image(),
	"brush": preload("uid://cu3fv8f0plu8w").get_image()
}

var regions: Array[Rect2] = [
	Rect2(0, 0, 50, 50),
	Rect2(50, 0, 50, 50),
	Rect2(100, 0, 50, 50),
]

@onready var timer: Timer = $Timer
var current_mouse: Image = cursor_images.get("brush")
var current_hotspot: Vector2
var frame: int = 0

func _ready() -> void:
	timer.timeout.connect(_on_timer_timeout)
	Input.set_custom_mouse_cursor(current_mouse.get_region(regions[frame]))


func _process(_delta: float) -> void:
	if GameManager.is_in_draw_phase and not GameManager.is_paused:
		current_mouse = cursor_images.get("brush")
		current_hotspot = hotspots.get("brush")
	else:
		current_mouse = cursor_images.get("mouse")
		current_hotspot = hotspots.get("mouse")


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		AudioManager.play_squish()

func _on_timer_timeout() -> void:
	frame = wrapi(frame + 1, 0, 3)
	update_mouse_image()


func update_mouse_image() -> void:
	Input.set_custom_mouse_cursor(
		current_mouse.get_region(regions[frame]), 
		Input.CursorShape.CURSOR_ARROW,
		current_hotspot
	)
