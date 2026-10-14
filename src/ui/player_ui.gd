extends CanvasLayer


@export var max_ink := 1000

@onready var draw_texture: TextureRect = $DrawPhase/DrawTexture

func _ready() -> void:
	draw_texture.max_ink = max_ink
