extends AnimationPlayer

@export var ranked: Ranked

func _ready() -> void:
	await ranked.request_done
	play("in")


func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name == "in":
		play("out")
