extends Label

@export var player: Player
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
	
	var playeruuid = player.player1uuid if is_player1 else player.player2uuid
	var matches = ranked.matches1json["data"] if is_player1 else ranked.matches2json["data"]

	var count = 0
	var time = 0
	
	for i in matches:
		if i["result"]["uuid"] == playeruuid.replace("-", ""):
			time += i["result"]["time"]
			count += 1
	
	var average = time / count
	
	text = ms_to_time(average)
