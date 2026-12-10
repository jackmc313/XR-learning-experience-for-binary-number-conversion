extends Node3D

var selected_conversion: String = ""
var explanation_open: bool = false

func start_practice(conversion: String) -> void:
	selected_conversion = conversion
	$ExplanationBoard.visible = false
	
	var number_node = $NumberControls/Number
	number_node.current_value = 0

	match selected_conversion:
		"Binary to Decimal", "Binary to Hexadecimal":
			number_node.digit_type = "Binary"

		"Decimal to Binary", "Decimal to Hexadecimal":
			number_node.digit_type = "Decimal"

		"Hexadecimal to Binary", "Hexadecimal to Decimal":
			number_node.digit_type = "Hexadecimal"

	number_node.update_display()
	$TitleLabel.text = "Practice: " + conversion
	update_result()

#this is needed because the button click sound registers the buttons even if they are invisble
func set_interaction_enabled(enabled: bool) -> void:
	$NumberControls/Number/Increase/CollisionShape3D.disabled = not enabled
	$NumberControls/Number/Decrease/CollisionShape3D.disabled = not enabled
	$BackButton/CollisionShape3D.disabled = not enabled
	$ExplanationButton/CollisionShape3D.disabled = not enabled
	
func update_result() -> void:
	var number_node = $NumberControls/Number
	var value: int = number_node.current_value
	var result = ""
	var result_type = ""

	match selected_conversion:
		"Binary to Decimal":
			result_type = "Decimal Equivalent"
			result = str(value)

		"Decimal to Binary":
			result_type = "Binary Equivalent"
			result = to_binary(value)

		"Binary to Hexadecimal":
			result_type = "Hexadecimal Equivalent"
			result = to_hexadecimal(value)

		"Hexadecimal to Binary":
			result_type = "Binary Equivalent"
			result = to_binary(value)

		"Decimal to Hexadecimal":
			result_type = "Hexadecimal Equivalent"
			result = to_hexadecimal(value)

		"Hexadecimal to Decimal":
			result_type = "Decimal Equivalent"
			result = str(value)

	$ResultLabel.text = result_type + ":\n" + result

func to_binary(number: int) -> String:
	return "0" if number == 0 else String.num_int64(number, 2)

func to_hexadecimal(number: int) -> String:
	return "0" if number == 0 else String.num_int64(number, 16).to_upper()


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
