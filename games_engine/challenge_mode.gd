extends Node3D
var current_answer: String = ""

func _ready() -> void:
	var poke = get_tree().current_scene.find_child("XRToolsPoke", true, false)

	if poke:
		var poke_body = poke.get_node("PokeBody")
		poke_body.body_contact_start.connect(_on_poke_body_contact_start)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_poke_body_contact_start(body: Node3D) -> void:
	if body.has_method("press"):
		body.press()


func _on_button_1_button_pressed(value: String) -> void:
	if value == "CLEAR":
		current_answer = ""
		$QuestionBoard/AnswerLabel.text = ""

	elif value == "SUBMIT":
		print("Submit pressed")

	else:
		current_answer += value
		$QuestionBoard/AnswerLabel.text = current_answer
