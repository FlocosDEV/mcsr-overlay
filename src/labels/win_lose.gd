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

	return "%02d:%02d" % [minutes, seconds]

@export var player_log: Node

func _ready() -> void:
	player_log.start_info.connect(start)
	
func start(_log_player2) -> void:
	await ranked.request_done
	
	var playeruuid = player.player1uuid if is_player1 else player.player2uuid
	var matches = ranked.matches1json["data"] if is_player1 else ranked.matches2json["data"]

	var win := 0
	var lose := 0
	
	for i in matches:
		if abs(i["date"] - Time.get_unix_time_from_system()) <= 43200:
			win += 1 if i["result"]["uuid"] == playeruuid.replace("-", "") else 0
			lose += 1 if not i["result"]["uuid"] == playeruuid.replace("-", "") else 0
	
	text = str(win) + "/" + str(lose)
