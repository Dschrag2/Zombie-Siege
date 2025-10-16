extends Control

@onready var Crosshair : Label = get_node("ColorRect/Crosshair")
@onready var Gun = get_parent().get_parent().get_node("Player/GunController")

@onready var Player = get_parent().get_parent().get_node("Player")
@onready var health_bar = $HealthBar

func _ready() -> void:
	health_bar.max_value = Player.maxHealth

func _process(delta: float) -> void:
	var status = Gun.hand_node.can_shoot
	
	if status:
		Crosshair.add_theme_color_override("font_color", Color(0,1,0))
	else:
		Crosshair.add_theme_color_override("font_color", Color(1,0,0))

	health_bar.value = Player.currHealth
