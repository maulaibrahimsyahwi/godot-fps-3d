extends Control

@onready var resume_button = $ResumeButton
@onready var quit_button = $QuitButton

func _ready():
	resume_button.pressed.connect(unpause_game)
	quit_button.pressed.connect(quit_to_menu)
	hide()

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		if get_tree().paused:
			unpause_game()
		else:
			pause_game()

func pause_game():
	get_tree().paused = true
	show()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func unpause_game():
	get_tree().paused = false
	hide()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func quit_to_menu():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://MainMenu.tscn")
