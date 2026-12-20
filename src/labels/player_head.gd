extends TextureRect

@export var player: Node

@export var is_player1 : bool

func _ready() -> void:
	await player.request_done
	
	var http = HTTPRequest.new()
	add_child(http)
	
	http.request_completed.connect(
		func(_result, _code, _headers, body):
			var image = Image.new()
			image.load_png_from_buffer(body)
			var img_texture = ImageTexture.create_from_image(image)
			texture = img_texture
	)

	var url = "https://mc-api.io/render/FACE/%s?size=16" % (player.player1uuid if is_player1 else player.player2uuid)
	http.request(url)
