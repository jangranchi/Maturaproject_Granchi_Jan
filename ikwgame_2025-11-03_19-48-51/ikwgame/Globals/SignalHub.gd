extends Node


signal special_collison_detected
signal enemy_hit

func emit_special_collison_detected() -> void:
	special_collison_detected.emit()
	
func emit_enemy_hit() -> void:
	enemy_hit.emit()
