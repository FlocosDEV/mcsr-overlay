extends HBoxContainer

@export var option_button: OptionButton
@export var line_edit: LineEdit

var languages = {
	"English": "has made the advancement",
	"Norwegian": "har tatt fremskrittet",
	"Portuguese": "conquistou o progresso",
	"Pirate Speak": "accomplished something:",
	"LOLCAT": "haz maed da atfancemend",
	"Custom": null
}

var config = ConfigFile.new()

func _ready() -> void:
	config.load("user://settings.cfg")
	if config.get_value("General", "game_language"):
		option_button.selected = config.get_value("General", "game_language")
		
		if not config.get_value("General", "game_language") == 5:
			line_edit.text = languages[option_button.get_item_text(config.get_value("General", "game_language"))]
		else:
			line_edit.editable = true
			if config.get_value("General", "game_custom_language"):
				line_edit.text = config.get_value("General", "game_custom_language")
	
	Global.language = option_button.selected
	Global.language_text = line_edit.text
	
	
	option_button.item_selected.connect(_option_button_item_selected)
	line_edit.text_changed.connect(_line_edit_text_changed)


func _option_button_item_selected(index):
	Global.language = index
	line_edit.editable = index == 5
	if not index == 5:
		Global.language_text = languages[option_button.get_item_text(index)]
		line_edit.text = languages[option_button.get_item_text(index)]
	
	config.set_value("General", "game_language", index)
	config.save("user://settings.cfg")

func _line_edit_text_changed(new_text):
	Global.language_text = new_text
	config.set_value("General", "game_custom_language", new_text)
	config.save("user://settings.cfg")
