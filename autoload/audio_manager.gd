extends Node

var current_music: String

@onready var music_player: AudioStreamPlayer = $MusicPlayer

var music: Dictionary[String, AudioStreamOggVorbis] = {
	"game": preload("uid://dr34vc8jnpvu"),
}

func play_music(music_name: String) -> void:
	music_player.stream = music.get(music_name)
	music_player.play()
	current_music = music_name
