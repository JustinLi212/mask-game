extends Control

signal back_pressed

@onready var back_button: Button = $AudioOptions/BackButton

func _ready() -> void:
	hide()
	
	if back_button and not back_button.pressed.is_connected(_on_back_pressed):
		back_button.pressed.connect(_on_back_pressed)

func _on_back_pressed() -> void:
	back_pressed.emit()
	hide()
