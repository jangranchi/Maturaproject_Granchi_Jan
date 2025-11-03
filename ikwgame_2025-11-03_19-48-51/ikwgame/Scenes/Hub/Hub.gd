extends Control


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("esc"):
		GameManager.load_mainmenu_scene()


func _on_upgrade_button_pressed() -> void:
	GameManager.load_upgrade_station_scene()


func _on_main_menue_button_pressed() -> void:
	GameManager.load_mainmenu_scene()


func _on_button_pressed() -> void:
	GameManager.load_level1_scene()
