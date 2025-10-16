extends Control

@onready var player = get_parent().get_parent().get_node("Player")
@onready var spawner = get_parent().get_parent().get_node("Spawner")
@onready var rounds = $GridContainer/Label2
@onready var zombies = $GridContainer/Label3
@onready var end_game: AudioStreamPlayer2D = $EndGame


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player.currHealth <= 0 and not visible:
		end_game.play()
		visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
		rounds.text = "Rounds Survived: " + str(spawner.round)
		zombies.text = "Zombies Killed: " + str(spawner.totalZombies - spawner.currZombies)
		
		get_tree().paused = true

func _on_quit_button_pressed() -> void:
	get_tree().quit()
