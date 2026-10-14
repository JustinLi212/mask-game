extends Node

var current_music: String

@onready var music_player: AudioStreamPlayer = $MusicPlayer
@onready var sfx_player: AudioStreamPlayer = $SFXPlayer
@onready var ambience_player: AudioStreamPlayer = $AmbiencePlayer
@onready var voiceline_player: AudioStreamPlayer = $VoicelinePlayer

var music: Dictionary[String, AudioStreamOggVorbis] = {
	"main_menu": preload("uid://cddwpnj3qh7gp"),
	"game": preload("uid://bmlhl85fmey2h"),
}

var squish: bool = true


var squishes: Array[AudioStreamWAV] = [
	preload("uid://ddfd0kh7hnae4"),
	preload("uid://cp0n6w1xepjqq"),
	preload("uid://csmkm67bwk1qm"),
]

var tutorials: Array[TutorialText] = [
	preload("uid://bd63rkujg6pcn"),
	preload("uid://2rbpu38wx6ur"),
	preload("uid://dx1yec57fqpyx"),
	preload("uid://bvwhqtvjva21u"),
	preload("uid://ctld848hk3nv7"),
	preload("uid://quf31mcpak5"),
]

func play_music(music_name: String) -> void:
	music_player.stream = music.get(music_name)
	music_player.play()
	current_music = music_name

func play_squish() -> void:
	if not squish:
		return
	sfx_player.stream = squishes.pick_random()
	sfx_player.play()


func play_voiceline(voiceline: String) -> void:
	voiceline_player.stream = load(voiceline)
	voiceline_player.play()
	await voiceline_player.finished
	EventBus.voiceline_finished.emit()


func stop_voiceline() -> void:
	voiceline_player.stop()
