extends TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup_texture()


func setup_texture() -> void:
	texture = DrawableTexture2D.new()
	texture.setup(1280, 1280, DrawableTexture2D.DRAWABLE_FORMAT_RGBA8, Color.TRANSPARENT)
