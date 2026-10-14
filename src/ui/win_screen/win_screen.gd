extends TextureRect

@onready var label: Label = $Label
@onready var label_2: Label = $Label2
@onready var v_box_container: VBoxContainer = $VBoxContainer
@onready var label_3: Label = $Label3
@onready var level_time_label: Label = $LevelTime
@onready var finish: Control = $Finish


func _ready() -> void:
	hide()
	tree_exited.connect(func(): GameManager.is_on_win_screen = false)
	GameManager.level_finish.connect(on_win)

func pulse(item):
	var tween = create_tween().set_loops()
	tween.tween_property(item, "scale", Vector2(1.1, 1.1), 0.4).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(item, "scale", Vector2(1.0, 1.0), 0.4).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)

func spin(item):
	var tween = create_tween().set_loops()
	tween.tween_property(item, "rotation_degrees", 360.0, 2.0).as_relative()

func on_win():
	GameManager.is_on_win_screen = true
	show()
	pulse(label)
	pulse(label_2)
	spin(label_3)
	GameTimer.stop_timer()
	var minutes: int = int(GameTimer.level_time) / 60
	var seconds: int = int(GameTimer.level_time) % 60
	level_time_label.text = "Level Time: %02d:%02d" % [minutes, seconds]
	finish.visible = (GameManager.current_level_index == 6)

func _on_next_level_pressed() -> void:
	GameManager.next_level()

func _on_level_select_pressed() -> void:
	get_tree().change_scene_to_file("res://src/ui/level_select/level_select.tscn")
