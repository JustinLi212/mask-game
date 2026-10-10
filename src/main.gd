extends Node2D

@onready var countdown_timer: CountdownTimer = $UI/CountdownTimer
@onready var reveal_phase = $RevealPhase
@onready var draw_phase: CanvasLayer = $DrawPhase
@onready var death_counter: Label = $UI/Panel/MarginContainer/DeathCounter

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Started reveal phase")
	countdown_timer.start_countdown(5.0, start_draw_phase)
	draw_phase.visible = false
	update_ui()


func start_draw_phase():
	print("Started draw phase")
	reveal_phase.modulate = Color(0.0, 0.0, 0.0, 0.0)
	draw_phase.visible = true

func update_ui() -> void:
	death_counter.text = "Deaths: %d" % GameManager.death_counter
