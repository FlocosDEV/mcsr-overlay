extends Control

@export var color_rect: ColorRect
@export var topbar: Panel

var on_focus = true

#Color("212529ff")

func _process(delta: float) -> void:
	if on_focus:
		topbar.modulate = Color(1.0, 1.0, 1.0, 1.0)
		color_rect.material.set("shader_parameter/color1", lerp(color_rect.material.get("shader_parameter/color1"), Color("1d2024ff"), 10 * delta))
		color_rect.material.set("shader_parameter/color2", lerp(color_rect.material.get("shader_parameter/color2"), Color("212529ff"), 10 * delta))
	else:
		topbar.modulate = Color(1.0, 1.0, 1.0, 0.0)
		color_rect.material.set("shader_parameter/color1", lerp(color_rect.material.get("shader_parameter/color1"), Color("1d202400"), 10 * delta))
		color_rect.material.set("shader_parameter/color2", lerp(color_rect.material.get("shader_parameter/color2"), Color("21252900"), 10 * delta))

func _notification(what):
	if what == NOTIFICATION_WM_WINDOW_FOCUS_IN:
		on_focus = true
	elif what == NOTIFICATION_WM_WINDOW_FOCUS_OUT:
		on_focus = false
