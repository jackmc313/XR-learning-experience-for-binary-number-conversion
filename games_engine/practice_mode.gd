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
			$ExplanationBoard/Label3D.text = "BINARY TO DECIMAL\n\nEach binary digit represents a power of 2.\n\nStarting from the right, the place values are 1, 2, 4, 8, 16, 32, 64 and 128.\n\nMultiply each digit by its place value, then add the results."

		"Decimal to Binary":
			$ExplanationBoard/Label3D.text = "DECIMAL TO BINARY\n\nDivide the decimal number by 2 repeatedly.\n\nRecord each remainder (0 or 1).\n\nRead the remainders from bottom to top to get the binary answer."

		"Binary to Hexadecimal":
			$ExplanationBoard/Label3D.text = "BINARY TO HEXADECIMAL\n\nSplit the binary number into groups of four bits, starting from the right.\n\nConvert each group into its hexadecimal digit.\n\nFor example, 1010 becomes A."

		"Hexadecimal to Binary":
			$ExplanationBoard/Label3D.text = "HEXADECIMAL TO BINARY\n\nConvert each hexadecimal digit into four binary bits.\n\nFor example, A becomes 1010 and 5 becomes 0101.\n\nJoin the groups together to get the binary answer."

		"Decimal to Hexadecimal":
			$ExplanationBoard/Label3D.text = "DECIMAL TO HEXADECIMAL\n\nDivide the decimal number by 16 repeatedly.\n\nRecord each remainder.\n\nRemainders 10 to 15 become A to F.\n\nRead the remainders from bottom to top."

		"Hexadecimal to Decimal":
			$ExplanationBoard/Label3D.text = "HEXADECIMAL TO DECIMAL\n\nEach hexadecimal digit represents a power of 16.\n\nStarting from the right, the place values are 1, 16, 256 and 4096.\n\nMultiply each digit by its place value, then add the results."
