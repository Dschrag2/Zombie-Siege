extends Node3D

@export var bullet: PackedScene
@onready var shot_timer : Timer = $Timer

const BULLET_SPEED = 30.0
const SHOT_DELAY = 0.1

var can_shoot = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	shot_timer.wait_time = SHOT_DELAY
	
func shoot():
	if can_shoot:
		var new_bullet = bullet.instantiate()
		new_bullet.global_transform = $Muzzle.global_transform	# Setting bullet's location to muzzle's location
		#new_bullet.speed = BULLET_SPEED
		
		var scene_root = get_tree().root	# Getting root node of the scene
		scene_root.add_child(new_bullet)
		
		shot_timer.start()
		can_shoot = false

func _on_timer_timeout() -> void:
	can_shoot = true
