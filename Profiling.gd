extends Control

@onready var label = $VBoxContainer/Label
@onready var button1 = $VBoxContainer/Button
@onready var button2 = $VBoxContainer/Button2
@onready var button3 = $VBoxContainer/Button3

var question_index = 0

func _ready():
	button1.pressed.connect(_on_button1_pressed)
	button2.pressed.connect(_on_button2_pressed)
	button3.pressed.connect(_on_button3_pressed)
	show_question()


var questions = [
	{
		"text": "When you were young, what drove you to want to lead?",
		"b1": "I saw broken systems that needed fixing",
		"b2": "I believed in something greater than myself",
		"b3": "I knew I could make better decisions than those in charge",
		"p1": "systemic", "p2": "spiritual", "p3": "logic"
	},
	{
		"text": "A mentor offers you an opportunity but it conflicts with your principles. You:",
		"b1": "Evaluate whether the opportunity outweighs the cost",
		"b2": "Trust that if it feels wrong, it is wrong",
		"b3": "Consider what it means for the people depending on you",
		"p1": "logic", "p2": "spiritual", "p3": "systemic"
	},
	{
		"text": "What does justice mean to you?",
		"b1": "The right outcome, even if the process is imperfect",
		"b2": "What is morally ordained, regardless of law",
		"b3": "Whatever keeps society functioning fairly",
		"p1": "logic", "p2": "spiritual", "p3": "systemic"
	},
	{
		"text": "When have you felt most at peace with a hard decision?",
		"b1": "When the numbers supported it",
		"b2": "When my conscience was clear",
		"b3": "When the most people benefited",
		"p1": "logic", "p2": "spiritual", "p3": "systemic"
	},
	{
		"text": "What is your biggest fear as a leader?",
		"b1": "Making an irrational or uninformed decision",
		"b2": "Losing my sense of purpose or becoming hollow",
		"b3": "The whole structure collapsing under my watch",
		"p1": "logic", "p2": "spiritual", "p3": "systemic"
	},
	{
		"text": "How do you handle someone who is loyal but incompetent?",
		"b1": "Replace them, sentiment cannot override effectiveness",
		"b2": "Find a role where their heart still serves something",
		"b3": "Reassign them where they cause the least damage",
		"p1": "logic", "p2": "spiritual", "p3": "systemic"
	},
	{
		"text": "What do people misunderstand most about leadership?",
		"b1": "That it is about inspiration, it is really about decisions",
		"b2": "That it is about power, it is really about sacrifice",
		"b3": "That it is about individuals, it is really about structures",
		"p1": "logic", "p2": "spiritual", "p3": "systemic"
	}
]

func show_question():
	var q = questions[question_index]
	label.text = Global.player_name + ", " + q["text"]
	button1.text = q["b1"]
	button2.text = q["b2"]
	button3.text = q["b3"]

func register_answer(path):
	if path == "logic":
		Global.logic_score += 1
	elif path == "spiritual":
		Global.spiritual_score += 1
	elif path == "systemic":
		Global.systemic_score += 1
	
	question_index += 1
	
	if question_index < questions.size():
		show_question()
	else:
		Global.determine_path()
		get_tree().change_scene_to_file("res://Main.tscn")

func _on_button1_pressed():
	register_answer(questions[question_index]["p1"])

func _on_button2_pressed():
	register_answer(questions[question_index]["p2"])
	
func _on_button3_pressed():
	register_answer(questions[question_index]["p3"])


func _on_button_3_pressed() -> void:
	pass # Replace with function body.
