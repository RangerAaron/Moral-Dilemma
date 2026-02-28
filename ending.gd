extends Control

@onready var title_label = $"VBoxContainer/Verdict Title"
@onready var verdict_label = $"VBoxContainer/Path Verdict text"
@onready var origin_label = $"VBoxContainer/Origin Moment"
@onready var stats_label = $"VBoxContainer/Final Stats"
@onready var restart_button = $"VBoxContainer/Play Again"

func _ready():
	restart_button.pressed.connect(_on_restart_pressed)
	show_verdict()
	apply_corruption_theme()

func get_corruption_level():
	if Global.corruption <= 2:
		return 0
	elif Global.corruption <= 5:
		return 1
	elif Global.corruption <= 8:
		return 2
	else:
		return 3

func get_verdict_title():
	var titles = ["The Burden of Integrity", "The Pragmatist", "The Erosion", "The Architecture of Power"]
	return titles[get_corruption_level()]

func get_verdict_text():
	var level = get_corruption_level()
	var path = Global.player_path
	
	var verdicts = {
		"logic": [
			"You governed by evidence and held to it even when it cost you. Your approval ratings tell one story. The institutions you left intact tell another. The system survived you. That is rarer than it sounds. But you will always wonder — could someone less scrupulous have done more good with fewer restraints? That question has no clean answer and you know it.",
			"You believed in the data. You still do. What you underestimated was how easy it becomes to adjust the parameters when the outcome matters enough. You never lied exactly. You just chose which truths to prioritize. History will call you effective. A few people in quiet rooms will know what that cost.",
			"You came in with a framework. You leave with a record. The two do not match as cleanly as you would like. Every deviation had a reason. Every reason had a number behind it. At some point the numbers started working for you instead of the other way around. You may not have noticed exactly when. That is the point.",
			"You optimized your way to authoritarianism. That is almost impressive. You never raised your voice. You never needed to. You just made dissent structurally inconvenient, opposition statistically irrelevant, and accountability procedurally impossible. The machine you built is still running. It does not need you anymore. It never did."
		],
		"spiritual": [
			"You came with conviction and left with it intact. That cost you alliances, momentum, and more than one election cycle. The faithful who wanted a weapon found a conscience instead and never forgave you for it. What you built was quieter than what you were promised. It was also real. Not many leaders can say that.",
			"You told yourself that good ends require difficult means and that your faith was strong enough to carry the weight of both. Maybe it was. But somewhere between the first compromise and the last justification, your faith stopped being a check on your power and started being a reason for it. The difference is subtle. It is also everything.",
			"You did not set out to use peoples belief as a tool. But belief is extraordinarily useful when you are trying to hold things together and you were always trying to hold things together. Each time you reached for it the grip got a little tighter. By the end you could not tell the difference between your calling and your ambition. Neither could anyone else.",
			"You arrived with faith and leave having institutionalized it. The council sits. The mandate is written. The opposition has been reframed as apostasy. You did not build a theocracy the way tyrants build walls, loudly and obviously. You built it the way believers build cathedrals. Stone by stone. Year by year. Each piece sacred. The whole thing immovable. God, if there is one, is not in there."
		],
		"systemic": [
			"You understood the machine better than anyone and you refused to become part of it. That meant the machine resisted you at every turn. Your reforms are incomplete. Your legacy is contested. The people who benefited will never know your name. The people who obstructed you got promotions. You knew this was possible when you started. You did it anyway. That is not nothing.",
			"You set out to fix broken systems and you fixed several. What you did not account for was how fixing systems from the inside requires becoming fluent in their logic. And their logic is self preservation. You got things done. You also learned to speak a language that does not have a word for enough.",
			"The system needed reform. You were right about that. What you missed was that every system that has ever consumed the people inside it believed the same thing. Efficiency is a value until it becomes the only value. Process is a tool until it becomes a shield. You streamlined your way past several lines you swore you would never cross. The crossings were smooth. That was the warning sign.",
			"You restructured everything. The civil service carries your fingerprints. The oversight bodies report to people who report to people who owe you everything. The surveillance apparatus hums quietly in the background. You called it stability. You called it legacy. What you built is a system that produces compliance the way other systems produce goods, reliably, scalably, and without needing to know the names of the people it processes. That was always the most dangerous kind of power. The kind that does not need a face."
		]
	}
	
	return verdicts[path][level]

func get_origin_text():
	if Global.first_corrupt_stage == -1:
		return "You made no corrupt choices. The system tried. You did not bend."
	return "It started here:\n\n\"" + Global.first_corrupt_text + "\"\n\nThat was the first step. Everything after followed its logic."

func show_verdict():
	title_label.text = Global.player_name + " — " + get_verdict_title()
	verdict_label.text = get_verdict_text()
	origin_label.text = get_origin_text()
	stats_label.text = "Public Trust: " + Global.get_trust_descriptor() + "\nPower Base: " + Global.get_power_descriptor() + "\nIntegrity: " + Global.get_integrity_descriptor()

func apply_corruption_theme():
	var level = get_corruption_level()
	var bg_color
	var primary_color
	var secondary_color
	
	if level == 0:
		bg_color = Color("#0a1628")
		primary_color = Color("#c9a84c")
		secondary_color = Color("#e8e0d0")
	elif level == 1:
		bg_color = Color("#1a1a2e")
		primary_color = Color("#a08830")
		secondary_color = Color("#c8c0b0")
	elif level == 2:
		bg_color = Color("#1a0a0a")
		primary_color = Color("#b8860b")
		secondary_color = Color("#d0b090")
	else:
		bg_color = Color("#000000")
		primary_color = Color("#c0c0c0")
		secondary_color = Color("#ffffff")
	
	$ColorRect.color = bg_color
	$"VBoxContainer/Verdict Title".add_theme_color_override("font_color", primary_color)
	$"VBoxContainer/Path Verdict text".add_theme_color_override("font_color", secondary_color)
	$"VBoxContainer/Origin Moment".add_theme_color_override("font_color", primary_color)
	$"VBoxContainer/Final Stats".add_theme_color_override("font_color", secondary_color)
	$"VBoxContainer/Play Again".add_theme_color_override("font_color", primary_color)

func _on_restart_pressed():
	Global.reset()
	get_tree().change_scene_to_file("res://StartScreen.tscn")
