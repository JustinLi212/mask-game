class_name CountdownTimer
extends Node2D

var completion_callback: Callable

@onready var timer: Timer = $Timer
@onready var countdown_label: Label = $CanvasLayer/Panel/MarginContainer/CountdownLabel

func _ready() -> void:
	timer.one_shot = true
	timer.timeout.connect(_on_timer_timeout)

## Takes in a timer [code]duration[/code] and a [code]callback[/code] function
## to execute upon completion.
func start_countdown(duration: float, callback: Callable) -> void:
	completion_callback = callback

	timer.stop()
	timer.wait_time = duration
	countdown_label.text = str(ceili(duration))
	timer.start()

func _process(_delta: float) -> void:
	if not timer.is_stopped():
		countdown_label.text = str(ceili(timer.time_left))

func _on_timer_timeout() -> void:
	countdown_label.text = "0"
	if completion_callback.is_valid():
		completion_callback.call()
