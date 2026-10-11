extends TextureRect

@onready var label: Label = $Label
@onready var label_2: Label = $Label2
@onready var v_box_container: VBoxContainer = $VBoxContainer

func _ready() -> void:
	hide()
	GameManager.level_finish.connect(on_win)

func pulse(item):
	var tween = create_tween().set_loops()
	tween.tween_property(item, "scale", Vector2(1.1, 1.1), 0.4).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(item, "scale", Vector2(1.0, 1.0), 0.4).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)

func on_win():
	show()
	pulse(label)
	pulse(label_2)

func _on_next_level_pressed() -> void:
	GameManager.next_level()

func _on_level_select_pressed() -> void:
	get_tree().change_scene_to_file("res://src/ui/level_select/level_select.tscn")
