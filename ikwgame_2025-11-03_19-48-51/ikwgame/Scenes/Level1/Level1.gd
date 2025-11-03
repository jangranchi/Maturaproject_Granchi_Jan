extends Node2D

@onready var player_spawn: Marker2D = $PlayerSpawn
@onready var portal_spawn: Marker2D = $PortalSpawn
@export var ikw_scene: PackedScene
@export var portal_scene: PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var ikw = ikw_scene.instantiate()
	get_tree().current_scene.add_child(ikw)
	ikw.global_position = $PlayerSpawn.global_position
	var portal = portal_scene.instantiate()
	get_tree().current_scene.add_child(portal)
	portal.global_position = $PortalSpawn.global_position
