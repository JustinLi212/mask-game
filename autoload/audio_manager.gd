extends Node

var audio_stream_player: AudioStreamPlayer

var music: Dictionary[String, String] = {
	"game": "res://audio/music/paint_da_world.ogg",
}

func _ready() -> void:
	audio_stream_player = AudioStreamPlayer.new()
	add_child(audio_stream_player)

func play_music(music_name: String) -> void:
	audio_stream_player.stream = load(music.get(music_name))
	audio_stream_player.play()
