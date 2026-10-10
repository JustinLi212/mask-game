extends Node2D

@onready var countdown_timer: CountdownTimer = $CountdownTimer
@onready var reveal_phase = $RevealPhase
@onready var draw_phase: CanvasLayer = $DrawPhase

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Started reveal phase")
	countdown_timer.start_countdown(5.0, start_draw_phase)
	draw_phase.visible = false


func start_draw_phase():
	print("Started draw phase")
	reveal_phase.modulate = Color(0.0, 0.0, 0.0, 0.0)
	draw_phase.visible = true
