extends Control

var dragging = false
var drag_start_pos: Vector2i
var window_start_pos: Vector2i
var count: int = 0:
	set(val):
		count = val
		%Label.text = "%d" % count

func _input(event: InputEvent) -> void:
	if event.is_action_released("drag"):
		dragging = false
	elif dragging and event is InputEventMouseMotion:
		var current_pos = DisplayServer.mouse_get_position()
		DisplayServer.window_set_position(window_start_pos + (current_pos - drag_start_pos))

func _on_color_rect_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("drag"):
		dragging = true
		drag_start_pos = DisplayServer.mouse_get_position()
		window_start_pos = DisplayServer.window_get_position()

func _on_subtract_button_pressed() -> void:
	count -= 1

func _on_add_button_pressed() -> void:
	count += 1
