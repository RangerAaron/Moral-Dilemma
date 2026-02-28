extends Node

var logic_score = 0
var spiritual_score = 0
var systemic_score = 0
var permanent_trust_damage = 0
var player_path = ""
var power = 0
var corruption = 0
var approval = 100
var first_corrupt_stage = -1
var first_corrupt_text = ""
var player_name = ""

func determine_path():
	if logic_score >= spiritual_score and logic_score >= systemic_score:
		player_path = "logic"
	elif spiritual_score >= logic_score and spiritual_score >= systemic_score:
		player_path = "spiritual"
	else:
		player_path = "systemic"

func reset():
	logic_score = 0
	spiritual_score = 0
	systemic_score = 0
	player_path = ""
	power = 0
	corruption = 0
	approval = 100
	first_corrupt_stage = -1
	first_corrupt_text = ""
	permanent_trust_damage = 0
	player_name = ""
	
func get_trust_descriptor():
	var true_trust = approval - (corruption * 8) - permanent_trust_damage
	if true_trust >= 80:
		return "Unshakeable"
	elif true_trust >= 60:
		return "Strong"
	elif true_trust >= 40:
		return "Wavering"
	elif true_trust >= 20:
		return "Fractured"
	else:
		return "Collapsed"

func get_power_descriptor():
	if power <= 10:
		return "Fragile"
	elif power <= 25:
		return "Establishing"
	elif power <= 45:
		return "Consolidating"
	elif power <= 70:
		return "Entrenched"
	else:
		return "Absolute"

func get_integrity_descriptor():
	if corruption == 0:
		return "Unblemished"
	elif corruption <= 2:
		return "Tested"
	elif corruption <= 5:
		return "Questioned"
	elif corruption <= 8:
		return "Compromised"
	else:
		return "A memory"
