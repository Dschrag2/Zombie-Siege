extends Node3D

@export var zombieScene : PackedScene

@onready var timer = $Timer
@onready var label = get_parent().get_node("OverlayCanvas/Overlay/RoundContainer/Round")
@onready var spawn_points = get_children()

@export var init_enemies = 8
@export var time_between_waves = 5

var instance : CharacterBody3D
var scene_root : Node3D
var totalZombies = 0
var currZombies = 0
var round : int = 0
var newRound : bool = false
var distance
var player : CharacterBody3D
var distances = []
var spawn1 : Node3D
var spawn2 : Node3D
var base_spawn : int
var remainder : int
var num_enemies : int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = time_between_waves
	scene_root = get_parent()
	player = get_parent().get_node("Player")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if currZombies <= 0 and not newRound:
		round += 1
		label.text = str(round)
		newRound = true
		timer.start()
		num_enemies = init_enemies + 2*round

func _on_timer_timeout() -> void:
	if newRound:
		newRound = false
		distances = []
		
		# Calculate distance for each spawn point
		for spawn in spawn_points:
			if spawn is Node3D:
				distance = player.global_transform.origin.distance_to(spawn.global_transform.origin)
				distances.append({"node": spawn, "distance": distance})
		
		# Sort the distances in ascending order
		distances.sort_custom(func(a, b): return a["distance"] < b["distance"])
	
		spawn1 = distances[0]["node"]
		spawn2 = distances[1]["node"]
		
		base_spawn = num_enemies / 2
		remainder = num_enemies % 2
		
		for i in range(base_spawn + remainder):
			instance = zombieScene.instantiate()
			instance.name = "Zombie" + str(totalZombies)
			instance.position = Vector3(randf_range(-2, 2), 0, randf_range(2, 2)) + spawn1.global_transform.origin
			scene_root.add_child(instance)
			totalZombies += 1
			currZombies += 1
			
		for i in range(base_spawn):
			instance = zombieScene.instantiate()
			instance.name = "Zombie" + str(totalZombies)
			instance.position = Vector3(randf_range(-2, 2), 0, randf_range(2, 2)) + spawn2.global_transform.origin
			scene_root.add_child(instance)
			totalZombies += 1
			currZombies += 1
		
