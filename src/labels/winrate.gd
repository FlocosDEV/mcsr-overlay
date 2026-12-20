extends Label

@export var ranked: Node

@export var is_player1: bool

@export var player_log: Node

func _ready() -> void:
	player_log.start_info.connect(start)
	
func start(_log_player2) -> void:
	await ranked.request_done
	
	var playedMatches = ranked.player1json["data"]["statistics"]["season"]["playedMatches"]["ranked"] if is_player1 else ranked.player2json["data"]["statistics"]["season"]["playedMatches"]["ranked"]
	var wins = ranked.player1json["data"]["statistics"]["season"]["wins"]["ranked"] if is_player1 else ranked.player2json["data"]["statistics"]["season"]["wins"]["ranked"]
	
	var winrate = wins / playedMatches * 100
	
	text = str(snapped(winrate, 0.01)) + "%"
