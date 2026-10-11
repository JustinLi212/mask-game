extends Node2D

@export var auto_start: bool = true

@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var timer_label: Label = $CanvasLayer/Panel/MarginContainer/TimerLabel

var elapsed_time: float = 0.0
var level_time: float = 0.0
var is_running: bool = false

func _ready() -> void:
	if auto_start:
		start_timer()

func _process(delta: float) -> void:
	if is_running:
		elapsed_time += delta
		level_time += delta
		print(elapsed_time, level_time)
		_update_timer_label()

func start_timer() -> void:
	is_running = true

func stop_timer() -> float:
	is_running = false
	return elapsed_time

func reset_timer() -> void:
	elapsed_time = 0.0
	level_time = 0.0
	_update_timer_label()

func reset_level_timer() -> void:
	level_time = 0.0

func set_hud_visible(is_visible: bool) -> void:
	canvas_layer.visible = is_visible

func _update_timer_label() -> void:
	var minutes: int = int(elapsed_time) / 60
	var seconds: int = int(elapsed_time) % 60
	timer_label.text = "%02d:%02d" % [minutes, seconds]
