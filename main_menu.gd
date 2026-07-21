extends Control

@onready var start_button = $StartButton
@onready var difficulty_option = $DifficultyOption

func _ready():
	start_button.pressed.connect(_on_start_pressed)
	difficulty_option.item_selected.connect(_on_difficulty_selected)
	
	difficulty_option.add_item("Easy", 0)
	difficulty_option.add_item("Standard", 1)
	difficulty_option.add_item("Hard", 2)
	difficulty_option.select(1)
	
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_start_pressed():
	get_tree().change_scene_to_file("res://lessons_reference/video_16/game.tscn")

func _on_difficulty_selected(index: int):
	Global.current_difficulty = index
