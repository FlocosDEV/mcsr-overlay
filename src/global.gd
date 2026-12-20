extends Node

signal open_log

var log_path = ""
var nickname = ""

var config = ConfigFile.new()

func _ready() -> void:
	var err = config.load("user://settings.cfg")
	
	if err != OK:
		return
	
	log_path = config.get_value("General", "log_path")
	nickname = config.get_value("General", "nickname")
	
	print(log_path, nickname)
