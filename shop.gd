extends Control

@onready var music = $elmusic
@onready var skin_display = $CharacterBody2D/SkinDisplay

@export var skins: Array[Texture2D] = []

func _ready():
	music.play()
	
	if not skins.is_empty():
		var id = clampi(SkinManager.selected_skin, 0, skins.size() - 1)
		skin_display.texture = skins[id]

func _on_exit_pressed() -> void:
	pass # Replace with function body.
	get_tree().change_scene_to_file("res://menu.tscn")


func _on_skins_pressed() -> void:
	if $SkinsSection.visible:
		$SkinsSection.hide()
	else:
		$SkinsSection.show()
