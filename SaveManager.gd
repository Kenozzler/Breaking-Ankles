extends Node

var lifetime_jukes: int = 0
var juke_currency: int = 0
var unlocked_skins: Array[int] = [0]

const SAVE_PATH = "user://savegame.cfg"

func _ready():
	load_game()

func add_juke():
	lifetime_jukes += 1
	juke_currency += 1
	save_game()

func save_game():
	var config = ConfigFile.new()

	config.set_value("progress", "selected_skin", SkinManager.selected_skin)
	config.set_value("progress", "lifetime_jukes", lifetime_jukes)
	config.set_value("progress", "juke_currency", juke_currency)
	config.set_value("progress", "unlocked_skins", unlocked_skins)

	var error = config.save(SAVE_PATH)

	if error != OK:
		push_error("Failed to save game!")

func load_game():
	var config = ConfigFile.new()

	if config.load(SAVE_PATH) != OK:
		return

	lifetime_jukes = int(config.get_value("progress", "lifetime_jukes", 0))
	juke_currency = int(config.get_value("progress", "juke_currency", 0))
	unlocked_skins = Array(config.get_value("progress", "unlocked_skins", [0]), TYPE_INT, "", null)
