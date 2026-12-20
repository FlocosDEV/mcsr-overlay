extends Label

@export var ranked: Node

@export var is_player1: bool

@export var player_log: Node

func _ready() -> void:
	player_log.start_info.connect(start)
	
func start(_log_player2) -> void:
	await ranked.request_done
	
	text = str(int(ranked.player1json["data"]["seasonResult"]["highest"] if is_player1 else ranked.player2json["data"]["seasonResult"]["highest"]))
