extends Control


var tutorial_text: TutorialText
@onready var tutorial_label: Label = $MarginContainer/TutorialLabel


func _ready() -> void:
	tutorial_text = AudioManager.tutorials[GameManager.current_level_index - 1]
	tutorial_label.text = tutorial_text.text
	AudioManager.play_voiceline(tutorial_text.voice_line)
	EventBus.voiceline_finished.emit(_on_voiceline_finished)

func _on_voiceline_finished() -> void:
	var tween = create_tween()
	tween.tween_property(tutorial_label, "modulate:a", 0.0, 0.5)
