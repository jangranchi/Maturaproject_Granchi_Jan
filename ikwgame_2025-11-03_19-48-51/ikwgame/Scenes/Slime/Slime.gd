extends CharacterBody2D

@export var speed: float = 60.0
@export var max_health: int = 10
@export var xp_drop_scene: PackedScene

var health: int = max_health
var direction: Vector2 = Vector2.ZERO
var player_in_range: bool = false
var player: Node2D = null

func _ready() -> void:
	# optional: look for player in scene
	player = get_tree().get_root().get_node_or_null("Path/To/Player")
	$Area2D.body_entered.connect(_on_body_entered)
	$Area2D.body_exited.connect(_on_body_exited)

func _physics_process(_delta: float) -> void:
	if player_in_range and player:
		# Move toward the player
		direction = (player.global_position - global_position).normalized()
		velocity = direction * speed
		move_and_slide()
	else:
		velocity = Vector2.ZERO
		move_and_slide()

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("Player"):
		player_in_range = true
		player = body

func _on_body_exited(body: Node) -> void:
	if body == player:
		player_in_range = false
		player = null

func _enter_tree() -> void:
	SignalHub.enemy_hit.connect(take_damage)

func flash_red() -> void:
	var sprite = $Sprite2D
	sprite.modulate = Color(1,0,0)
	await get_tree().create_timer(0.15).timeout
	sprite.modulate = Color (1,1,1)

func take_damage(amount: int) -> void:
	health -= amount
	print("Slime took damage! Health:", health)
	flash_red()
	if health <= 0:
		drop_experience()
		die()

func die() -> void:
	queue_free()

func drop_experience() -> void:
	if xp_drop_scene:
		call_deferred("_spawn_xp_orb")

func _spawn_xp_orb() -> void:
	var xp_orb = xp_drop_scene.instantiate()
	get_tree().current_scene.add_child(xp_orb)
	xp_orb.global_position = global_position
