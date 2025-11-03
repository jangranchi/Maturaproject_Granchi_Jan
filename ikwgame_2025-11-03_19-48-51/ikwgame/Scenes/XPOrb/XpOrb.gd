extends Area2D

@export var xp_amount: int = 5
@export var speed: float = 60.0

@export var attract_distance: float = 250.0  

var player: Node2D = null

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")

func _physics_process(delta: float) -> void:
	if player:
		var distance = global_position.distance_to(player.global_position)
		if distance < attract_distance:
			var dir = (player.global_position - global_position).normalized()
			position += dir * speed * delta

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("Player"):
		GameManager.add_experience(xp_amount)
		queue_free()
