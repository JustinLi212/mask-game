extends Node2D

@export var level_number: int
@export var clipping_masks: Node

var reveal_tween: Tween

@onready var reveal_phase = $RevealPhase
@onready var draw_phase: CanvasLayer = $PlayerUi/DrawPhase
@onready var death_counter: Label = $PlayerUi/Panel/MarginContainer/DeathCounter
@onready var ready_button: TextureButton = $PlayerUi/DrawPhase/HBoxContainer/ReadyButton
@onready var reset_button: TextureButton = $PlayerUi/DrawPhase/HBoxContainer/ResetButton
@onready var player: Player = $Player
@onready var button_animation_player: AnimationPlayer = $PlayerUi/DrawPhase/HBoxContainer/ButtonAnimationPlayer
@onready var _3d_reset_button: Node3D = $"PlayerUi/DrawPhase/HBoxContainer/ResetButton/SubViewportContainer/ResetSubViewport/3DResetButton"
@onready var back_buffer_copy: BackBufferCopy = $BackBufferCopy

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.player_won.connect(_on_player_won)
	print("Started reveal phase")
	if AudioManager.current_music != "game":
		AudioManager.play_music("game")
	GameManager.is_in_draw_phase = true
	player.can_move = false
	ready_button.pressed.connect(_on_ready_pressed)
	reset_button.pressed.connect(_on_reset_pressed)
	reset_all_mask_editing()
	GameManager.current_level = self
	GameManager.current_level_index = level_number
	GameManager.current_level.update_ui()

func _on_ready_pressed() -> void:
	toggle_visible_draw_ui()
	GameManager.is_in_draw_phase = false
	
	print("Started platformer phase")
	button_animation_player.play("show_reset")
	ready_button.release_focus()
	update_ui()
	if reveal_tween and reveal_tween.is_running():
		reveal_tween.kill()
	reveal_tween = create_tween()
	reveal_tween.tween_property(back_buffer_copy, "modulate:a", 1.0, 1.0)
	await reveal_tween.finished
	player.can_move = true
	disable_all_mask_editing()


func _on_reset_pressed() -> void:
	print("Resetting")
	toggle_visible_draw_ui()
	GameManager.is_in_draw_phase = true
	
	_3d_reset_button.press()
	button_animation_player.play("show_ready")
	reset_button.release_focus()
	
	player._on_died()
	player.can_move = false
	reset_all_mask_editing()
	if reveal_tween and reveal_tween.is_running():
		reveal_tween.kill()
	reveal_tween = create_tween()
	reveal_tween.tween_property(back_buffer_copy, "modulate:a", 0, 0.5)


func reset_objects() -> void:
	reset_descendants(reveal_phase)

func reset_descendants(parent_node: Node) -> void:
	for child in parent_node.get_children():
		if child.has_method("reset"):
			child.reset()
		reset_descendants(child)


func _on_player_won() -> void:
	reset_button.visible = false

func update_ui() -> void:
	death_counter.text = "Deaths: %d" % GameManager.death_counter


func disable_all_mask_editing() -> void:
	if not clipping_masks: return
	for mask: ClippingMask in clipping_masks.get_children():
		mask.movable = false
		mask.scalable = false
		mask.make_copy()

func reset_all_mask_editing() -> void:
	if not clipping_masks: return
	for mask: ClippingMask in clipping_masks.get_children():
		mask.movable = mask.original_movable
		mask.scalable = mask.original_scalable
		mask.reset()

func toggle_visible_draw_ui():
	var vis: bool = $PlayerUi/DrawPhase/ColorOptions.visible
	
	$PlayerUi/DrawPhase/ColorOptions.visible = not vis
	$PlayerUi/DrawPhase/InkBar.visible = not vis
	$PlayerUi/DrawPhase/HBoxContainer/UndoButton.visible = not vis
