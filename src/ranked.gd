class_name Ranked
extends Node

signal request_done

@export var player: Node

var player1json : Dictionary
var player2json : Dictionary

var matches1json : Dictionary
var matches2json : Dictionary

var playerjson
var matchesjson

@export var player_log: Node

func _ready() -> void:
	player_log.start_info.connect(start)
	
func start(_log_player2) -> void:
	await player.request_done
	
	player1json = await check_ranked(player.player1uuid)
	player2json = await check_ranked(player.player2uuid)
	
	matches1json = await check_matches(player.player1uuid)
	matches2json = await check_matches(player.player2uuid)
	
	request_done.emit()

func check_ranked(player_uuid) -> Dictionary:
	var http = HTTPRequest.new()
	add_child(http)
	http.use_threads = true
	
	http.request_completed.connect(
		func(_result, _code, _headers, body):
			var json = JSON.parse_string(body.get_string_from_utf8())
			
			playerjson = json
	)

	var url = "https://api.mcsrranked.com/users/%s" % player_uuid
	http.request(url)
	
	await http.request_completed
	return playerjson

func check_matches(player_uuid) -> Dictionary:
	var http = HTTPRequest.new()
	add_child(http)
	http.use_threads = true
	
	http.request_completed.connect(
		func(_result, _code, _headers, body):
			var json = JSON.parse_string(body.get_string_from_utf8())
			
			matchesjson = json
	)

	var url = "https://api.mcsrranked.com/users/%s/matches?type=2&count=100" % player_uuid
	http.request(url)
	
	await http.request_completed
	return matchesjson
