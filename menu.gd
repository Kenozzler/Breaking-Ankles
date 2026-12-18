extends Control

var audio_started = false

func _input(event):
	if audio_started:
		return

	if event is InputEventMouseButton or event is InputEventKey:
		$Music.play()
		audio_started = true

@onready var music = $Music

func _ready():
	music.play()

func _on_play_pressed():
	get_tree().change_scene_to_file("res://game/game.tscn")

func _on_instructions_pressed() -> void:
	get_tree().change_scene_to_file("res://instructions.tscn")

func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://credits.tscn")


func _on_skins_pressed() -> void:
	get_tree().change_scene_to_file("res://shop.tscn")
