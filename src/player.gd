class_name Player
extends Node

signal request_done

var player1 := ""
var player2 := ""

var player1uuid = ""
var player2uuid = "" 
var uuid = ""
var player_profilename = ""

@export var player_log: Node

func _ready() -> void:
	player_log.start_info.connect(start)
	
func start(log_player2) -> void:
	player1 = Global.nickname
	player2 = log_player2
	
	player1uuid = await check_uuid(player1)
	player2uuid = await check_uuid(player2)
	player1 = await check_name(player1uuid)
	player2 = await check_name(player2uuid)
	
	request_done.emit()

func check_uuid(player_name) -> String:
	var http = HTTPRequest.new()
	add_child(http)
	http.use_threads = true
	
	http.request_completed.connect(
		func(_result, _code, _headers, body):
			var json = JSON.parse_string(body.get_string_from_utf8())
			
			if not "error" in json:
				uuid = json["uuid"]
			else:
				uuid = ""
	)

	var url = "https://mc-api.io/profile/" + player_name + "/JAVA"
	http.request(url)
	
	await http.request_completed
	return uuid

func check_name(player_uuid) -> String:
	var http = HTTPRequest.new()
	add_child(http)
	http.use_threads = true
	
	http.request_completed.connect(
		func(_result, _code, _headers, body):
			var json = JSON.parse_string(body.get_string_from_utf8())
			
			if not "error" in json:
				player_profilename = json["decodedTexture"]["profileName"]
			else:
				player_profilename = ""
	)

	var url = "https://mc-api.io/profile/" + player_uuid
	http.request(url)
	
	await http.request_completed
	return player_profilename
