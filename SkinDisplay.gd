extends Sprite2D

@export var skins: Array[Texture2D] = []

func _ready() -> void:
	if skins.is_empty():
		push_warning("No skins assigned!")
		return

	var skin_id = clampi(SkinManager.selected_skin, 0, skins.size() - 1)

	texture = skins[skin_id]

	print("Loaded skin:", skin_id)
