extends CharacterBody2D

@onready var marker_2d: Marker2D = $Marker2D
@onready var health_bar: ProgressBar = $HealthBar
@export var projectile_scene: PackedScene

@export var shoot_cooldown: float = 0.3
const SPEED: float = 200
var can_shoot: bool = true

var max_health: int
var health: int


func _process(_delta: float) -> void:
	if Input.is_action_pressed("shoot") and can_shoot:
		shoot()

func shoot() -> void:
	var projectile = projectile_scene.instantiate()
	get_tree().current_scene.add_child(projectile)
	projectile.global_position = $Marker2D.global_position
	var mouse_pos = get_global_mouse_position()
	var direction = (mouse_pos - projectile.global_position).normalized()
	projectile.direction = direction
	projectile.rotation = direction.angle()
	can_shoot = false
	await get_tree().create_timer(shoot_cooldown).timeout
	can_shoot = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	var input_vector = Vector2.ZERO
	if Input.is_action_pressed("move_up"):
		input_vector.y -= 1
	if Input.is_action_pressed("move_down"):
		input_vector.y += 1
	if Input.is_action_pressed("move_left"):
		input_vector.x -= 1
	if Input.is_action_pressed("move_right"):
		input_vector.x += 1
	input_vector = input_vector.normalized()
	velocity = input_vector * SPEED
	move_and_slide()

func _enter_tree() -> void:
	SignalHub.special_collison_detected.connect(take_damage)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_health = GameManager.player_max_health
	health = max_health
	health_bar.max_value = max_health
	health_bar.value = health

func take_damage() -> void:
	health -= 1
	print("Player took damage! Health:", health)
	flash_red()
	health_bar.value = health
	if health <= 0:
		die()

func flash_red() -> void:
	var sprite = $Sprite2D
	sprite.modulate = Color(1,0,0)
	await get_tree().create_timer(0.15).timeout
	sprite.modulate = Color (1,1,1)

func die() -> void:
	print("Player died!")
	queue_free()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("Enemy"):
		print("Special collision detected with:", area.name)
		SignalHub.emit_special_collison_detected()
