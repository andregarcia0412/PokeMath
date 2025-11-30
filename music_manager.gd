# MusicManager.gd (como Autoload)
extends Node

var music_player: AudioStreamPlayer
var current_stream: AudioStream
var current_playback_position: float = 0.0

func _ready():
	# Cria o player de música uma vez, no início
	music_player = AudioStreamPlayer.new()
	add_child(music_player)
	music_player.bus = "Music"

func play_music(music_stream: AudioStream, volume: float = 0.0):
	# Se é a mesma música que já está tocando, não faz nada
	if music_player.stream == music_stream and music_player.playing:
		return
	
	# Se é uma música diferente, salva a posição atual (se houver)
	if music_player.stream and music_player.stream != music_stream:
		current_playback_position = 0.0
	
	# Configura a nova música
	music_player.stream = music_stream
	music_player.volume_db = volume
	music_player.play(current_playback_position)
	current_stream = music_stream

func stop_music():
	if music_player.playing:
		current_playback_position = music_player.get_playback_position()
		music_player.stop()

func pause_music():
	if music_player.playing:
		current_playback_position = music_player.get_playback_position()
		music_player.stream_paused = true

func resume_music():
	if music_player.stream and not music_player.playing:
		music_player.stream_paused = false
		music_player.play(current_playback_position)

func set_volume(volume: float):
	music_player.volume_db = volume

# Função para obter informações da música atual
func get_music_info() -> Dictionary:
	return {
		"playing": music_player.playing,
		"position": music_player.get_playback_position() if music_player.playing else current_playback_position,
		"stream": music_player.stream
	}
