extends Node

var current_music: String

@onready var music_player: AudioStreamPlayer = $MusicPlayer
@onready var sfx_player: AudioStreamPlayer = $SFXPlayer
@onready var ambience_player: AudioStreamPlayer = $AmbiencePlayer

var music: Dictionary[String, AudioStreamOggVorbis] = {
	"game": preload("uid://dr34vc8jnpvu"),
}


var squishes: Array[AudioStreamWAV] = [
	preload("uid://ddfd0kh7hnae4"),
	preload("uid://cp0n6w1xepjqq"),
	preload("uid://csmkm67bwk1qm"),
]

func play_music(music_name: String) -> void:
	music_player.stream = music.get(music_name)
	music_player.play()
	current_music = music_name

func play_squish() -> void:
	sfx_player.stream = squishes.pick_random()
	sfx_player.play()
