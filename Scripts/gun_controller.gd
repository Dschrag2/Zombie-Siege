extends Node

var shotgun_scene = preload("res://Scenes/shotgun.tscn")
var sniper_scene = preload("res://Scenes/sniper.tscn")
var rifle_scene = preload("res://Scenes/rifle.tscn")
var pistol_scene = preload("res://Scenes/pistol.tscn")

var hand : Marker3D
var back : Marker3D
var hand_weapon
var back_weapon
var hand_node
var back_node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hand = get_parent().get_node("Hand")
	back = get_parent().get_node("Back")
	hand_weapon = "Pistol"
	back_weapon = null
	equip_weapon()

func equip_weapon():
	# Deleting current weapon
	if hand_weapon:
		if hand_node:
			hand_node.queue_free()
		if hand_weapon == "Pistol":
			hand_node = pistol_scene.instantiate()
		elif hand_weapon == "Shotgun":
			hand_node = shotgun_scene.instantiate()
		elif hand_weapon == "Rifle":
			hand_node = rifle_scene.instantiate()
		elif hand_weapon == "Sniper":
			hand_node = sniper_scene.instantiate()
		hand.add_child(hand_node)
	if back_weapon:
		if back_node:
			back_node.queue_free()
		if back_weapon == "Pistol":
			back_node = pistol_scene.instantiate()
		elif back_weapon == "Shotgun":
			back_node = shotgun_scene.instantiate()
		elif back_weapon == "Rifle":
			back_node = rifle_scene.instantiate()
		elif back_weapon == "Sniper":
			back_node = sniper_scene.instantiate()
		back.add_child(back_node)
		
func get_weapon(weapon):
	back_weapon = weapon
	equip_weapon()

func swap_weapon():
	if back_weapon:
		var temp = back_weapon
		back_weapon = hand_weapon
		hand_weapon = temp
	equip_weapon()

func shoot():
	if hand_node:
		hand_node.shoot()
