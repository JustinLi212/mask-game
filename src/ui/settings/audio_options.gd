extends Control

var master_bus: int
var music_bus: int
var sfx_bus: int
var ambience_bus: int

@onready var master_slider: Slider = %MasterSlider
@onready var music_slider: Slider = %MusicSlider
@onready var sfx_slider: Slider = %SFXSlider
@onready var ambience_slider: HSlider = %AmbienceSlider

func _ready() -> void:
	master_bus = AudioServer.get_bus_index("Master")
	music_bus = AudioServer.get_bus_index("Music")
	sfx_bus = AudioServer.get_bus_index("SFX")
	ambience_bus = AudioServer.get_bus_index("Ambience")
	
	master_slider.value = db_to_linear(AudioServer.get_bus_volume_db(master_bus))
	music_slider.value = db_to_linear(AudioServer.get_bus_volume_db(music_bus))
	sfx_slider.value = db_to_linear(AudioServer.get_bus_volume_db(sfx_bus))
	ambience_slider.value = db_to_linear(AudioServer.get_bus_volume_db(ambience_bus))
	
	master_slider.value_changed.connect(_on_master_value_changed)
	music_slider.value_changed.connect(_on_music_value_changed)
	sfx_slider.value_changed.connect(_on_sfx_value_changed)
	ambience_slider.value_changed.connect(_on_ambience_value_changed)

func _on_master_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(master_bus, linear_to_db(value))

func _on_music_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(music_bus, linear_to_db(value))

func _on_sfx_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(sfx_bus, linear_to_db(value))


func _on_ambience_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(ambience_bus, linear_to_db(value))



func _on_squish_check_box_toggled(toggled_on: bool) -> void:
	AudioManager.squish = not toggled_on
