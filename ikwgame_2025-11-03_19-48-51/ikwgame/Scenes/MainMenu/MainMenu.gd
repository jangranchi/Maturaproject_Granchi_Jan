extends Control

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("space"):
		GameManager.load_hub_scene()
