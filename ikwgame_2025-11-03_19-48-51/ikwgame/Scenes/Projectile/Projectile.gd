extends Area2D

@export var lifespan: int = 2
@export var speed: float = 400.0
var direction: Vector2 = Vector2.ZERO

func _ready() -> void:
	await get_tree().create_timer(lifespan).timeout
	queue_free()

func _physics_process(delta: float) -> void:
	position += direction * speed * delta

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("Enemy"):
		body.take_damage(GameManager.projectile_damage)
		queue_free()  # destroy bullet on hit
