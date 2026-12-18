extends Label

func _process(_delta):
	text = "Ankles Breaken: " + str(SaveManager.lifetime_jukes)
