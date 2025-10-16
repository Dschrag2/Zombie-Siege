extends Node3D

@export var bullet: PackedScene
@onready var shot_timer : Timer = $Timer

const BULLET_SPEED = 35.0
const SHOT_DELAY = 0.5
const num_bullets = 5
var can_shoot = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	shot_timer.wait_time = SHOT_DELAY
	shot_timer.start()
	
func shoot():
	if can_shoot:
		for i in range(num_bullets):
			var new_bullet = bullet.instantiate()
			if i == 0:
				new_bullet.global_transform = $Muzzle1.global_transform
			elif i == 1:
				new_bullet.global_transform = $Muzzle2.global_transform
			elif i == 2:
				new_bullet.global_transform = $Muzzle3.global_transform
			elif i == 3:
				new_bullet.global_transform = $Muzzle4.global_transform
			elif i == 4:
				new_bullet.global_transform = $Muzzle5.global_transform

			# Scale up the bullet
			new_bullet.scale *= 3.0  # Adjust the scale multiplier as needed
			
			new_bullet.SPEED = BULLET_SPEED
			new_bullet.POWER = 1
			new_bullet.TYPE = "NORMAL"
			
			var scene_root = get_tree().root	# Getting root node of the scene
			scene_root.add_child(new_bullet)
		
		shot_timer.start()
		can_shoot = false

func _on_timer_timeout() -> void:
	can_shoot = true
