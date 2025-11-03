extends Node

const MAIN_MENU = preload("res://Scenes/MainMenu/MainMenu.tscn")
const HUB = preload("res://Scenes/Hub/Hub.tscn")
const UPGRADE_STATION = preload("res://Scenes/UpgradeStation/UpgradeStation.tscn")
const LEVEL1 = preload("res://Scenes/Level1/Level1.tscn")

const TOTAL_XP_PATH: String = "user://xp_data.tres"

@export var xp_data: TotalXPData

var next_scene: PackedScene
var experience: int = 0
var player_max_health: int = 5
var projectile_damage: int = 1

func _ready() -> void:
	load_xp_data()

func load_mainmenu_scene() -> void:
	next_scene=MAIN_MENU
	get_tree().change_scene_to_packed(MAIN_MENU)
	
func load_hub_scene() -> void:
	next_scene=HUB
	get_tree().change_scene_to_packed(HUB)

func load_upgrade_station_scene() -> void:
	next_scene=UPGRADE_STATION
	get_tree().change_scene_to_packed(UPGRADE_STATION)

func load_level1_scene() -> void:
	next_scene=LEVEL1
	get_tree().change_scene_to_packed(LEVEL1)



func add_experience(amount: int) ->void:
	experience += amount
	print("XP gained:", amount, "| Total XP:", experience)
	save_xp_data()
	
func save_xp_data() -> void:
	if xp_data == null:
		xp_data = TotalXPData.new()
	xp_data.total_xp = experience
	xp_data.player_max_health = player_max_health
	xp_data.projectile_damage = projectile_damage
	var result = ResourceSaver.save(xp_data, TOTAL_XP_PATH)
	if result != OK:
		push_warning("Failed to save XP data!")

func load_xp_data() -> void:
	if ResourceLoader.exists(TOTAL_XP_PATH):
		var loaded = ResourceLoader.load(TOTAL_XP_PATH)
		if loaded and loaded is TotalXPData:
			xp_data = loaded
			experience = xp_data.total_xp
			player_max_health = xp_data.player_max_health
			projectile_damage = xp_data.projectile_damage
			print("Loaded XP:", experience)
		else:
			push_warning("Failed to load XP data correctly.")
	else:
		xp_data = TotalXPData.new()
		experience = 0
		save_xp_data()
