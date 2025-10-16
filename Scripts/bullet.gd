extends Node3D

@onready var spawner = get_parent().get_node("Level/Spawner")
@onready var player = get_parent().get_node("Level/Player")
@onready var gunshot: AudioStreamPlayer3D = $Gunshot

@export var SPEED = 50
@export var POWER = 1	# How many zombies a bullet can kill
@export var TYPE = "NORMAL"
const LIFE_TIME = 2

var count = 0

func _ready() -> void:
	gunshot.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	global_translate(-global_transform.basis.z.normalized() * SPEED * delta)	
	
	# deletes the bullet if enough time has elapsed
	count += delta
	if count > LIFE_TIME:
		queue_free()

func _on_area_3d_body_entered(body: Node3D) -> void:
	if "Zombie" in body.name:
		body.hit()
		if TYPE == "SNIPER":
			body.queue_free()
			spawner.currZombies -= 1
			player.currency += 10
			POWER -= 1
			if POWER <= 0:
				queue_free()		
		else:
			body.currHealth -= 1
			if body.currHealth == 0:
				body.queue_free()
				spawner.currZombies -= 1
				player.currency += 10
			queue_free()
	else:
		queue_free()
