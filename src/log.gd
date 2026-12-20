extends Node

signal start_info(player: String)

var log_file: FileAccess
var last_position: int = 0

var last_player = ""

func _ready():
	await get_tree().create_timer(0.5).timeout
	open_file()
	
	Global.open_log.connect(open_file)

func open_file():
	log_file = FileAccess.open(Global.log_path + "/latest.log", FileAccess.READ)
	print(Global.log_path + "/lastest.log")
	
	if log_file == null:
		print("Erro ao abrir log: ", FileAccess.get_open_error())
		return
	
	log_file.seek_end()
	last_position = log_file.get_position()
	
	print("Monitorando Minecraft...")

func _process(_delta):
	if log_file == null:
		return
	
	var current_size = FileAccess.open(Global.log_path + "/latest.log", FileAccess.READ).get_length()
	
	if current_size < last_position:
		log_file.close()
		log_file = FileAccess.open(Global.log_path + "/latest.log", FileAccess.READ)
		last_position = 0

	if current_size > last_position:
		log_file.seek(last_position)

		while not log_file.eof_reached():
			var line = log_file.get_line()

			if line.is_empty():
				continue
			
			var phrase = Global.language_text

			if line.contains(phrase):
				var words = line.split(" ")
				var index = words.find(Global.language_text.split(" ")[0])

				if index > 0:
					var player_name = words[index - 1]
					print(player_name)
					print((not (player_name == Global.nickname)), (not (last_player == player_name)))
					if (not (player_name == Global.nickname)) and (not (last_player == player_name)):
						start_info.emit(player_name)
						last_player = player_name

		last_position = log_file.get_position()
