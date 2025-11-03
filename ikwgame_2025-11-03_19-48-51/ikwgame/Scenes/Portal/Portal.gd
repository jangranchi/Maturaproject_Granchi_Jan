extends Area2D

@export var target_scene: String = "res://Scenes/Hub.tscn"

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("Player"):
		await get_tree().create_timer(0.1).timeout
		GameManager.load_hub_scene()
