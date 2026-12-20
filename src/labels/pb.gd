extends Label

@export var ranked: Node

@export var is_player1: bool

func ms_to_time(ms: int) -> String:
	@warning_ignore("integer_division")
	var seconds = ms / 1000
	@warning_ignore("integer_division")
	var minutes = seconds / 60
	seconds %= 60

	return "%0d:%02d" % [minutes, seconds]

@export var player_log: Node

func _ready() -> void:
	player_log.start_info.connect(start)
	
func start(_log_player2) -> void:
	await ranked.request_done
	
	if ranked.player1json["data"]["statistics"]["total"]["bestTime"]["ranked"] if is_player1 else ranked.player2json["data"]["statistics"]["total"]["bestTime"]["ranked"]:
		text = ms_to_time(ranked.player1json["data"]["statistics"]["total"]["bestTime"]["ranked"] if is_player1 else ranked.player2json["data"]["statistics"]["total"]["bestTime"]["ranked"])
	else:
		text = "null"
