extends CharacterBody3D

@onready var agent = $NavigationAgent3D
@onready var timer = $Hit_Timer
@onready var zombie_groan: AudioStreamPlayer3D = $ZombieGroan
@onready var audio_timer: Timer = $AudioTimer
@onready var zombie_hit: AudioStreamPlayer3D = $ZombieHit

@export var maxHealth : float = 5
@export var time_between_attacks = 5

var SPEED = randf_range(0.8, 1.2) * 7.0
var target : Vector3
var currHealth : float
var player : CharacterBody3D
var canHit : bool = true

func _ready() -> void:
	player = get_parent().get_node("Player")
	timer.wait_time = time_between_attacks
	timer.one_shot = true
	timer.start()
	currHealth = maxHealth
	
	audio_timer.wait_time = randf_range(5,10)
	audio_timer.one_shot = true
	audio_timer.start()

func _process(delta: float) -> void:
	target = player.global_transform.origin	# Get player's location
	updateTargetLoction(target)
	
	if currHealth == 1:
		SPEED = 9

func _physics_process(delta):
	look_at(target)
	rotation.x = 0
	rotation.z = 0
	
	var currLocation = global_transform.origin
	var nextLocation =  agent.get_next_path_position()
	var newVelocity = (nextLocation - currLocation).normalized() * SPEED
	velocity = newVelocity
	move_and_slide()
	
	if position.distance_to(target) < 3.0:
		if canHit:
			player.hit()
			canHit = false
			timer.start()
			player.currHealth -= 1

func updateTargetLoction(target):
	agent.set_target_position(target)

func _on_hit_timer_timeout() -> void:
	canHit = true

func _on_audio_timer_timeout() -> void:
	zombie_groan.play()
	audio_timer.wait_time = randf_range(5,15)
	audio_timer.start()
	
func hit():
	zombie_hit.play()
