extends Node

@onready var music_player: AudioStreamPlayer = $MusicPlayer

var music: Dictionary[String, String] = {
	"game": "res://audio/music/paint_da_world.ogg",
}

func play_music(music_name: String) -> void:
	music_player.stream = load(music.get(music_name))
	music_player.play()
