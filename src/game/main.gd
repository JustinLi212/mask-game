extends Node2D

@onready var game_timer = $PlayerUi/GameTimer
@onready var reveal_phase = $RevealPhase
@onready var draw_phase: CanvasLayer = $PlayerUi/DrawPhase
@onready var death_counter: Label = $PlayerUi/Panel/MarginContainer/DeathCounter
@onready var ready_button: TextureButton = $PlayerUi/DrawPhase/HBoxContainer/ReadyButton
@onready var player: Player = $Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Started reveal phase")
	AudioManager.play_music("game")
	player.can_move = false
	ready_button.pressed.connect(_on_ready_pressed)

func _on_ready_pressed() -> void:
	print("Started platformer phase")
	ready_button.release_focus()
	var tween = create_tween()
	tween.tween_property(reveal_phase, "modulate:a", 0.0, 1.5)
	update_ui()
	await tween.finished
	player.can_move = true

func update_ui() -> void:
	death_counter.text = "Deaths: %d" % GameManager.death_counter
