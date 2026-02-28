extends Control

@onready var label = $VBoxContainer/Label
@onready var button1 = $VBoxContainer/Button
@onready var button2 = $VBoxContainer/Button2
@onready var stats_label = $VBoxContainer/Label2

var stage = 0
var dilemmas = []
var showing_consequence = false
var watch_lines = [
	"We have been watching since before you had a name for what you wanted.",
	"Every leader believes they are different. You are no exception.",
	"The record does not care about your reasons.",
	"Someone is always watching.",
	"History is paying attention.",
	"The room takes note.",
	"This will be remembered.",
	"Every decision leaves a mark."
]

var corrupt_narrator_lines = [
	"They all tell themselves it was necessary.",
	"That is how it starts. Quietly.",
	"You did not hesitate as long as you expected.",
	"Noted. Filed. Forgotten by everyone but the record.",
	"The first one is always the hardest. Was it?"
]

var moral_narrator_lines = [
	"Integrity is expensive. You are learning that.",
	"The right choice. For now it costs you. Later it may cost more.",
	"They will call it weakness. They are not entirely wrong.",
	"You held the line. The line is getting harder to see.",
	"Conviction is a luxury. You are still paying for it."
]

func _ready():
	button1.pressed.connect(_on_button1_pressed)
	button2.pressed.connect(_on_button2_pressed)
	dilemmas = load_dilemmas()
	show_stage()

func show_stage():
	if stage < dilemmas.size():
		var d = dilemmas[stage]
		label.text = Global.player_name + ", " + d["text"]
		button1.text = d["b1"]
		button2.text = d["b2"]
		stats_label.text = "Public Trust: " + Global.get_trust_descriptor()
	else:
		show_ending()

func apply_choice(is_corrupt, stat_changes):
	var trust_before = Global.get_trust_descriptor()
	
	if is_corrupt:
		Global.corruption += 1
		Global.permanent_trust_damage += 6
		if Global.first_corrupt_stage == -1:
			Global.first_corrupt_stage = stage
			Global.first_corrupt_text = dilemmas[stage]["text"]
	for key in stat_changes:
		if key == "approval":
			Global.approval += stat_changes[key]
		elif key == "power":
			Global.power += stat_changes[key]
	
	stage += 1
	showing_consequence = true
	button1.text = "Continue"
	button2.hide()
	label.text = get_consequence_text(is_corrupt, trust_before)
	stats_label.text = "Public Trust: " + Global.get_trust_descriptor()

func _on_button1_pressed():
	if showing_consequence:
		showing_consequence = false
		button2.show()
		show_stage()
		return
	if stage < dilemmas.size():
		apply_choice(dilemmas[stage]["e1"], dilemmas[stage]["c1"])

func _on_button2_pressed():
	if stage < dilemmas.size():
		apply_choice(dilemmas[stage]["e2"], dilemmas[stage]["c2"])

func show_ending():
	get_tree().change_scene_to_file("res://Ending.tscn")

func load_dilemmas():
	if Global.player_path == "logic":
		return Dilemmas.get_logic_path()
	elif Global.player_path == "spiritual":
		return Dilemmas.get_spiritual_path()
	else:
		return Dilemmas.get_systemic_path()
		
func get_consequence_text(is_corrupt, trust_before):
	var trust_after = Global.get_trust_descriptor()
	var consequence = ""
	
	if is_corrupt:
		consequence = "Decision logged. " + Global.player_name + ", your flexibility has been noted."
		consequence += "\n\n" + corrupt_narrator_lines[randi() % corrupt_narrator_lines.size()]
	else:
		consequence = "Decision logged. " + Global.player_name + ", your coalition grows impatient."
		consequence += "\n\n" + moral_narrator_lines[randi() % moral_narrator_lines.size()]
	
	if trust_before != trust_after:
		consequence += "\n\nPublic Trust: " + trust_before + " → " + trust_after
	
	if randi() % 3 == 0:
		consequence += "\n\n— " + watch_lines[randi() % watch_lines.size()]
	
	return consequence
