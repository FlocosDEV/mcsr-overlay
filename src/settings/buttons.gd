extends HBoxContainer

@export var settings: Button
@export var settings_window: Window

func _ready() -> void:
	settings.pressed.connect(func(): settings_window.visible = true)
