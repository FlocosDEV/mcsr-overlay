extends Label

@export var player: Node
@export var is_player1 : bool

func _ready() -> void:
	await player.request_done
	
	text = player.player1 if is_player1 else player.player2
