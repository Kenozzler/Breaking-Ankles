extends Button

@export var skin_id: int = 0
@export var price: int = 100
@export var skin_texture: Texture2D
@export var skin_display: Sprite2D

var original_name: String
var message_id: int = 0


func _ready():
	original_name = text

	if not pressed.is_connected(_on_pressed):
		pressed.connect(_on_pressed)


func _on_pressed():

	# Preview skin
	if skin_display != null and skin_texture != null:
		skin_display.texture = skin_texture

	# Already owned
	if SaveManager.unlocked_skins.has(skin_id):
		SkinManager.selected_skin = skin_id
		SaveManager.save_game()
		show_message("EQUIPPED!")
		return

	# Check lifetime jukes
	if SaveManager.lifetime_jukes < price:
		show_message("NEED MORE JUKES!")
		return

	# Unlock skin
	SaveManager.unlocked_skins.append(skin_id)

	# Equip skin
	SkinManager.selected_skin = skin_id

	# Save
	SaveManager.save_game()

	show_message("PURCHASED!")


func show_message(message: String):
	message_id += 1
	var current_message = message_id

	text = message

	await get_tree().create_timer(1.5).timeout

	if current_message == message_id:
		text = original_name
