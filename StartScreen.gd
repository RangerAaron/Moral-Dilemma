extends Control

@onready var start_button = $VBoxContainer/Start
@onready var exit_button = $VBoxContainer/Exit
@onready var name_input = $VBoxContainer/LineEdit

func _on_start_pressed():
	if name_input.text.strip_edges() != "":
		Global.player_name = name_input.text.strip_edges()
		get_tree().change_scene_to_file("res://Profiling.tscn")

func _ready():
	start_button.pressed.connect(_on_start_pressed)
	exit_button.pressed.connect(_on_exit_pressed)

func _on_exit_pressed():
	get_tree().quit()
