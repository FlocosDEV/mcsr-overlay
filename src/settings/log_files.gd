extends HBoxContainer

@export var button: Button
@export var file_dialog: FileDialog
@export var line_edit: LineEdit

var config = ConfigFile.new()

func _ready() -> void:
	config.load("user://settings.cfg")
	
	if config.get_value("General", "log_path"):
		line_edit.text = config.get_value("General", "log_path")
	
	button.pressed.connect(func(): file_dialog.popup())
	file_dialog.dir_selected.connect(_file_dialog_dir_seleced)
	
func _file_dialog_dir_seleced(path):
	config.load("user://settings.cfg")
	line_edit.text = path
	Global.log_path = path
	config.set_value("General", "log_path", path)
	config.save("user://settings.cfg")
	Global.open_log.emit()
