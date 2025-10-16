extends Control

@onready var end = get_parent().get_parent().get_node("GameOverCanvas/EndScreen")

var is_paused : bool = false:
	set(value):
		if not end.visible:
			is_paused = value
			get_tree().paused = is_paused
			visible = is_paused
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Pause"):
		is_paused = !is_paused
		if is_paused:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
func _on_resume_pressed() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	is_paused = false

func _on_quit_pressed() -> void:
	get_tree().quit()
