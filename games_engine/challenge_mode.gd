
extends Node3D

var current_answer: String = ""
var correct_answer: String = ""
var selected_conversion: String = ""

var score: int = 0
var questions_answered: int = 0
var has_submitted: bool = false

const HEX_DIGITS = "0123456789ABCDEF"


func _ready() -> void:
	var poke = get_tree().current_scene.find_child("XRToolsPoke", true, false)

	if poke:
		var poke_body = poke.get_node("PokeBody")
		poke_body.body_contact_start.connect(_on_poke_body_contact_start)


func start_challenge(conversion: String) -> void:
	selected_conversion = conversion
	score = 0
	questions_answered = 0
	$ExplanationBoard.visible = false

	$QuestionBoard/ScoreLabel.text = "Score: 0/0"
	generate_question()


func generate_question() -> void:

	var number = randi_range(0, 255)
	var source = ""
	var from_type = ""
	var to_type = ""

	match selected_conversion:
		"Binary to Decimal":
			source = to_binary(number)
			correct_answer = str(number)
			from_type = "Binary"
			to_type = "Decimal"

		"Decimal to Binary":
			source = str(number)
			correct_answer = to_binary(number)
			from_type = "Decimal"
			to_type = "Binary"

		"Binary to Hexadecimal":
			source = to_binary(number)
			correct_answer = to_hexadecimal(number)
			from_type = "Binary"
			to_type = "Hexadecimal"

		"Hexadecimal to Binary":
			source = to_hexadecimal(number)
			correct_answer = to_binary(number)
			from_type = "Hexadecimal"
			to_type = "Binary"

		"Decimal to Hexadecimal":
			source = str(number)
			correct_answer = to_hexadecimal(number)
			from_type = "Decimal"
			to_type = "Hexadecimal"

		"Hexadecimal to Decimal":
			source = to_hexadecimal(number)
			correct_answer = str(number)
			from_type = "Hexadecimal"
			to_type = "Decimal"

		_:
			print("Unknown conversion: ", selected_conversion)
			return
			
	update_keypad(to_type)
	$QuestionBoard/QuestionLabel.text = "Convert " + source + " from " + from_type + " to " + to_type

	current_answer = ""
	has_submitted = false

	$QuestionBoard/AnswerLabel.text = ""
	$QuestionBoard/FeedbackLabel.text = ""


func to_binary(number: int) -> String:
	var result = ""

	while number > 0:
		result = str(number % 2) + result
		number = number / 2

	if result.is_empty():
		result = "0"

	return result

func to_hexadecimal(number: int) -> String:
	if number == 0:
		return "0"

	var result = ""

	while number > 0:
		var remainder = number % 16
		result = HEX_DIGITS.substr(remainder, 1) + result
		number = number / 16

	return result

func update_keypad(to_type: String) -> void:
	for button in $QuestionBoard/Keypad/Buttons.get_children():
		var should_show = true

		if to_type == "Binary":
			should_show = button.button_value in ["0", "1"]

		elif to_type == "Decimal":
			should_show = button.button_value in [
				"0", "1", "2", "3", "4",
				"5", "6", "7", "8", "9"
			]

		elif to_type == "Hexadecimal":
			should_show = true

		button.visible = should_show
		button.get_node("CollisionShape3D").disabled = not should_show
		
func _on_poke_body_contact_start(body: Node3D) -> void:
	if body.has_method("press"):
		body.press()


func _on_button_1_button_pressed(value: String) -> void:
	if value == "CLEAR":
		if not has_submitted:
			current_answer = ""
			$QuestionBoard/AnswerLabel.text = ""

	elif value == "SUBMIT":
		submit_answer()

	elif value == "NEXT":
			generate_question()

	elif not has_submitted:
		current_answer += value
		$QuestionBoard/AnswerLabel.text = current_answer

#this is needed because the button click sound registers the buttons even if they are invisble
func set_interaction_enabled(enabled: bool) -> void:
	for button in $QuestionBoard/Keypad/Buttons.get_children():
		button.get_node("CollisionShape3D").disabled = not enabled

	$QuestionBoard/Keypad/ClearButton/CollisionShape3D.disabled = not enabled
	$QuestionBoard/Keypad/SubmitButton/CollisionShape3D.disabled = not enabled
	$QuestionBoard/NextQuestionButton/CollisionShape3D.disabled = not enabled
	$QuestionBoard/BackButton/CollisionShape3D.disabled = not enabled
	$ExplanationButton/CollisionShape3D.disabled = not enabled

func submit_answer() -> void:
	if has_submitted or current_answer.is_empty():
		return

	has_submitted = true
	questions_answered += 1
	
	var sound_manager = get_tree().current_scene.get_node("XROrigin3D/SoundManager")
	

	if current_answer.strip_edges().to_upper() == correct_answer:
		score += 1
		$QuestionBoard/FeedbackLabel.text = "Correct!"
		sound_manager.get_node("CorrectSound").play()
	else:
		$QuestionBoard/FeedbackLabel.text = "Incorrect! Answer: " + correct_answer
		sound_manager.get_node("IncorrectSound").play()

	$QuestionBoard/ScoreLabel.text = "Score: " + str(score) + "/" + str(questions_answered)


func _on_back_button_button_pressed(value: String) -> void:
	get_tree().current_scene.get_node("XROrigin3D").show_menu()


func _on_explanation_button_button_pressed(value: String) -> void:
	$ExplanationBoard.visible = not $ExplanationBoard.visible

	if not $ExplanationBoard.visible:
		return

	match selected_conversion:
		"Binary to Decimal":
			$ExplanationBoard/Label3D.text = "BINARY TO DECIMAL\n\nBinary is base 2 and uses only 0 and 1.\n\nEach position represents a power of 2:\n128, 64, 32, 16, 8, 4, 2, 1.\n\nExample: 00000101\n4 + 1 = 5"

		"Decimal to Binary":
			$ExplanationBoard/Label3D.text = "DECIMAL TO BINARY\n\nDecimal is base 10 (digits 0-9).\nBinary is base 2 (digits 0 and 1).\n\nDivide the number by 2 repeatedly.\nRecord the remainder and read it from bottom to top.\n\nExample: 5 = 101"

		"Binary to Hexadecimal":
			$ExplanationBoard/Label3D.text = "BINARY TO HEXADECIMAL\n\nHexadecimal is base 16.\nIt uses 0-9 and A-F.\nA-F represent values 10-15.\n\nSplit binary into groups of four bits.\nConvert each group into one hexadecimal digit.\n\nExample: 1010 = A"

		"Hexadecimal to Binary":
			$ExplanationBoard/Label3D.text = "HEXADECIMAL TO BINARY\n\nHexadecimal uses 0-9 and A-F.\nA-F represent values 10-15.\n\nEach digit becomes 4 binary bits.\n\nExample: A5\nA (10) = 1010\n5 = 0101\n\nAnswer: 10100101"

		"Decimal to Hexadecimal":
			$ExplanationBoard/Label3D.text = "DECIMAL TO HEXADECIMAL\n\nHexadecimal is base 16.\nIt uses 0-9 and A-F.\nA-F represent values 10-15.\n\nDivide the number by 16 repeatedly.\nRead the remainders from bottom to top.\n\nExample: 26 = 1A"

		"Hexadecimal to Decimal":
			$ExplanationBoard/Label3D.text = "HEXADECIMAL TO DECIMAL\n\nHexadecimal is base 16.\nEach position represents a power of 16.\n\nPlace values: 256, 16, 1.\n\nExample: 1A\n1 x 16 = 16\n10 x 1 = 10\nAnswer = 26"
