extends Control

@onready var button_health: Button = $Button_Health
@onready var button_damage: Button = $Button_Damage
@onready var label_xp: Label = $Label_XP
@onready var damage_label: Label = $DamageLabel
@onready var health_label: Label = $HealthLabel
@export var health_upgrade_cost: int = 10
@export var damage_upgrade_cost: int = 15

func _ready() -> void:
	button_health.pressed.connect(_on_health_upgrade_pressed)
	button_damage.pressed.connect(_on_damage_upgrade_pressed)
	update_xp_label()
	update_health_label()
	update_damage_label()

func flash_red(label) -> void:
	label.modulate = Color(1,0,0)
	await get_tree().create_timer(0.15).timeout
	label.modulate = Color (1,1,1)

func update_xp_label() -> void:
	label_xp.text = "Current XP: " + str(GameManager.experience)

func update_health_label() -> void:
	health_label.text = "+1 Health
(cost 10 XP)
Current Health: " + str(GameManager.player_max_health)

func update_damage_label() -> void:
	damage_label.text = "+1 Damage
(cost 15 XP)
Current Damage: " + str(GameManager.projectile_damage)

func _on_health_upgrade_pressed() -> void:
	if GameManager.experience >= health_upgrade_cost:
		GameManager.experience -= health_upgrade_cost
		GameManager.save_xp_data()
		GameManager.player_max_health += 1
		print("Max health upgraded! New max:", GameManager.player_max_health)
		update_xp_label()
		update_health_label()
	else:
		print("Not enough XP for health upgrade!")
		flash_red(health_label)

func _on_damage_upgrade_pressed() -> void:
	if GameManager.experience >= damage_upgrade_cost:
		GameManager.experience -= damage_upgrade_cost
		GameManager.save_xp_data()
		GameManager.projectile_damage += 1
		print("Projectile damage upgraded! New max:", GameManager.projectile_damage)
		update_xp_label()
		update_damage_label()
	else:
		print("Not enough XP for damage upgrade!")
		flash_red(damage_label)

func _on_start_level_button_pressed() -> void:
	GameManager.load_hub_scene()
