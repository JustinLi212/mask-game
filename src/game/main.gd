extends Node2D

@export var level_number: int

@onready var game_timer = $PlayerUi/GameTimer
@onready var reveal_phase = $RevealPhase
@onready var draw_phase: CanvasLayer = $PlayerUi/DrawPhase
@onready var death_counter: Label = $PlayerUi/Panel/MarginContainer/DeathCounter
@onready var ready_button: TextureButton = $PlayerUi/DrawPhase/HBoxContainer/ReadyButton
@onready var player: Player = $Player
@export var clipping_masks: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Started reveal phase")
	AudioManager.play_music("game")
	player.can_move = false
	ready_button.pressed.connect(_on_ready_pressed)
	reset_all_mask_editing()
	GameManager.current_level = self
	GameManager.current_level_index = level_number
	GameManager.current_level.update_ui()

func _on_ready_pressed() -> void:
	toggle_visible_draw_ui()
	
	print("Started platformer phase")
	ready_button.release_focus()
	var tween = create_tween()
	tween.tween_property(reveal_phase, "modulate:a", 0.0, 1.5)
	update_ui()
	await tween.finished
	player.can_move = true
	disable_all_mask_editing()

func update_ui() -> void:
	death_counter.text = "Deaths: %d" % GameManager.death_counter

func disable_all_mask_editing() -> void:
	if not clipping_masks: return
	for mask: ClippingMask in clipping_masks.get_children():
		mask.movable = false
		mask.scalable = false

func reset_all_mask_editing() -> void:
	if not clipping_masks: return
	for mask: ClippingMask in clipping_masks.get_children():
		mask.movable = mask.original_movable
		mask.scalable = mask.original_scalable

func toggle_visible_draw_ui():
	var vis = $PlayerUi/DrawPhase/ColorOptions.visible
	
	$PlayerUi/DrawPhase/ColorOptions.visible = !vis
	$PlayerUi/DrawPhase/InkBar.visible = !vis
	$PlayerUi/DrawPhase/HBoxContainer.visible = !vis
