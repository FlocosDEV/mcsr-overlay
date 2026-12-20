extends LineEdit

var config = ConfigFile.new()

func _ready() -> void:
	config.load("user://settings.cfg")
	
	if config.get_value("General", "nickname"):
		text = config.get_value("General", "nickname")
	
	text_changed.connect(_text_changed)
	
func _text_changed(new_text):
	config.load("user://settings.cfg")
	Global.nickname = new_text
	config.set_value("General", "nickname", new_text)
	config.save("user://settings.cfg")
