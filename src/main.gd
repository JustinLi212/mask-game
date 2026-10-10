extends Node2D

@onready var countdown_timer: Node2D = $CountdownTimer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Started reveal phase")
	countdown_timer.start_countdown(5.0, start_draw_phase)


func start_draw_phase():
	print("Started draw phase")
