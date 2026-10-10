extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var tex := texture as DrawableTexture2D
	tex.setup(500, 500, DrawableTexture2D.DRAWABLE_FORMAT_RGBA8, Color.TRANSPARENT)
