extends OptionButton

var lang = {
	"English": "en",
	"Português": "pt"
}

var config = ConfigFile.new()

func _ready() -> void:
	config.load("user://settings.cfg")
	if config.get_value("General", "app_language"):
		selected = config.get_value("General", "app_language")
	
	TranslationServer.set_locale(lang[get_item_text(selected)])
	
	item_selected.connect(_option_button_item_selected)


func _option_button_item_selected(index):
	TranslationServer.set_locale(lang[get_item_text(index)])
	
	config.set_value("General", "app_language", index)
	config.save("user://settings.cfg")
