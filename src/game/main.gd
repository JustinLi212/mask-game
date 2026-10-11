extends Node2D

@onready var countdown_timer: CountdownTimer = $UI/CountdownTimer
@onready var reveal_phase = $RevealPhase
@onready var draw_phase: CanvasLayer = $DrawPhase
@onready var death_counter: Label = $UI/Panel/MarginContainer/DeathCounter
@onready var back_buffer_copy: BackBufferCopy = $BackBufferCopy

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Started reveal phase")
	AudioManager.play_music("game")
	back_buffer_copy.modulate.a = 0
	countdown_timer.start_countdown(5.0, start_platformer_phase)
	var tween = create_tween()
	tween.tween_property(back_buffer_copy, "modulate:a", 1, 5.0)
	update_ui()


func start_platformer_phase() -> void:
	print("Started platformer phase")

func update_ui() -> void:
	death_counter.text = "Deaths: %d" % GameManager.death_counter
