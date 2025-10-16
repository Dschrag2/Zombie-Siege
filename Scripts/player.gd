extends CharacterBody3D

@onready var gun_controller : Node = $GunController
@onready var camera_mount : Node3D = $Camera_mount
@onready var currency_label = get_parent().get_node("OverlayCanvas/Overlay/CurrencyContainer/Currency")
@onready var alert_label = get_parent().get_node("OverlayCanvas/Overlay/AlertContainer/Alert")
@onready var timer = $Timer
@onready var player_hit: AudioStreamPlayer3D = $PlayerHit

@export var maxHealth = 5

var currHealth = maxHealth
var sens_horizontal = 0.5
var sens_vertical = 0.5
var player_pos
var currency : int = 0

var Gate1 : Node3D
var Gate2 : Node3D
var Gate3 : Node3D
var Door1 : Node3D
var Door2 : Node3D
var Rifle: Node3D
var Shotgun : Node3D
var Sniper : Node3D
	
var nearGate1 : bool = false
var nearGate2 : bool = false
var nearGate3 : bool = false
var nearDoor1 : bool = false
var nearDoor2 : bool = false
var nearRifle : bool = false
var nearShotgun : bool = false
var nearSniper : bool = false

var Gate1Cost : int = 100
var Gate2Cost : int = 100
var Gate3Cost : int = 200
var Door1Cost : int = 400
var Door2Cost : int = 100
var RifleCost: int = 700
var ShotgunCost : int = 200
var SniperCost : int = 400

const SPEED = 10.0

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	Gate1 = get_parent().get_node("Decor/Gate")
	Gate2 = get_parent().get_node("Decor/Gate2")
	Gate3 = get_parent().get_node("Decor/Gate3")
	Door1 = get_parent().get_node("Decor/wood_door")
	Door2 = get_parent().get_node("Decor/wood_door2")
	Rifle = get_parent().get_node("Decor/Rifle")
	Shotgun = get_parent().get_node("Decor/Shotgun")
	Sniper = get_parent().get_node("Decor/Sniper")
	
	timer.wait_time = 5
	timer.one_shot = true
	timer.start()
	
func _input(event):
	if event is InputEventMouseMotion:
		rotate_y(deg_to_rad(-event.relative.x) * sens_horizontal)
		camera_mount.rotate_x(deg_to_rad(-event.relative.y) * sens_vertical)

func _process(event):
	currency_label.text = "$" + str(currency)

	if Input.is_action_just_pressed("Swap"):
		gun_controller.swap_weapon()

func _physics_process(delta: float) -> void:

	# Horizontal movement
	var input_dir = Input.get_vector("Left", "Right", "Forward", "Backward")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	velocity.x = direction.x * SPEED
	velocity.z = direction.z * SPEED

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	move_and_slide()

	# Shooting
	if Input.is_action_pressed("Shoot"):
		gun_controller.shoot()
		
	# If in range of doors
	player_pos = global_transform.origin
	if player_pos.distance_to(Gate1.global_transform.origin) <= 8 and Gate1Cost > 0:
		nearGate1 = true
		alert_label.text = "Open Gate ($" + str(Gate1Cost) + "): Tap Spacebar"
		if Input.is_action_pressed("Purchase") and currency >= Gate1Cost:
			currency -= Gate1Cost
			Gate1.get_node("StaticBody3D/CollisionShape3D").disabled = true
			Gate1.get_node("StaticBody3D/Gate").visible = false
			Gate1Cost = 0
	else:
		nearGate1 = false
		
	if player_pos.distance_to(Gate2.global_transform.origin) <= 8 and Gate2Cost > 0:
		nearGate2 = true
		alert_label.text = "Open Gate ($" + str(Gate2Cost) + "): Tap Spacebar"
		if Input.is_action_pressed("Purchase") and currency >= Gate2Cost:
			currency -= Gate2Cost
			Gate2.get_node("StaticBody3D/CollisionShape3D").disabled = true
			Gate2.get_node("StaticBody3D/Gate").visible = false
			Gate2Cost = 0
	else:
		nearGate2 = false
		
	if player_pos.distance_to(Gate3.global_transform.origin) <= 8 and Gate3Cost > 0:
		nearGate3 = true
		alert_label.text = "Open Gate ($" + str(Gate3Cost) + "): Tap Spacebar"
		if Input.is_action_pressed("Purchase") and currency >= Gate3Cost:
			currency -= Gate3Cost
			Gate3.get_node("StaticBody3D/CollisionShape3D").disabled = true
			Gate3.get_node("StaticBody3D/Gate").visible = false
			Gate3Cost = 0
	else:
		nearGate3 = false
		
	if player_pos.distance_to(Door1.global_transform.origin) <= 8 and Door1Cost > 0:
		nearDoor1 = true
		alert_label.text = "Open Door ($" + str(Door1Cost) + "): Tap Spacebar"
		if Input.is_action_pressed("Purchase") and currency >= Door1Cost:
			currency -= Door1Cost
			Door1.get_node("StaticBody3D/CollisionShape3D").disabled = true
			Door1.get_node("StaticBody3D/Wood").visible = false
			Door1.get_node("StaticBody3D/Knob").visible = false
			Door1Cost = 0
	else:
		nearDoor1 = false
		
	if player_pos.distance_to(Door2.global_transform.origin) <= 8 and Door2Cost > 0:
		nearDoor2 = true
		alert_label.text = "Open Door ($" + str(Door2Cost) + "): Tap Spacebar"
		if Input.is_action_pressed("Purchase") and currency >= Door2Cost:
			currency -= Door2Cost
			Door2.get_node("StaticBody3D/CollisionShape3D").disabled = true
			Door2.get_node("StaticBody3D/Wood").visible = false
			Door2.get_node("StaticBody3D/Knob").visible = false
			Door2Cost = 0
	else:
		nearDoor2 = false
		
	if player_pos.distance_to(Rifle.global_transform.origin) <= 8 and gun_controller.hand_weapon != "Rifle" and gun_controller.back_weapon != "Rifle":
		nearRifle = true
		alert_label.text = "Purchase Assault Rifle ($" + str(RifleCost) + "): Tap Spacebar"
		if Input.is_action_pressed("Purchase") and currency >= RifleCost:
			currency -= RifleCost
			gun_controller.get_weapon("Rifle")
	else:
		nearRifle = false
		
	if player_pos.distance_to(Shotgun.global_transform.origin) <= 8 and gun_controller.hand_weapon != "Shotgun" and gun_controller.back_weapon != "Shotgun":
		nearShotgun = true
		alert_label.text = "Purchase Shotgun ($" + str(ShotgunCost) + "): Tap Spacebar"
		if Input.is_action_pressed("Purchase") and currency >= ShotgunCost:
			currency -= ShotgunCost
			gun_controller.get_weapon("Shotgun")
	else:
		nearShotgun = false
		
	if player_pos.distance_to(Sniper.global_transform.origin) <= 8 and gun_controller.hand_weapon != "Sniper" and gun_controller.back_weapon != "Sniper":
		nearSniper = true
		alert_label.text = "Purchase Sniper ($" + str(SniperCost) + "): Tap Spacebar"
		if Input.is_action_pressed("Purchase") and currency >= SniperCost:
			currency -= SniperCost
			gun_controller.get_weapon("Sniper")
	else:
		nearSniper = false
	
	if not nearGate1 and not nearGate2 and not nearGate3 and not nearDoor1 and not nearDoor2 and not nearRifle and not nearShotgun and not nearSniper:
		alert_label.text = ""
	
func _on_timer_timeout() -> void:
	if currHealth < maxHealth:
		currHealth += 1
	timer.start()
	
func hit():
	player_hit.play()

func _on_area_3d_body_entered(body: Node3D) -> void:
	body.visible = false

func _on_area_3d_body_exited(body: Node3D) -> void:
	body.visible = true
