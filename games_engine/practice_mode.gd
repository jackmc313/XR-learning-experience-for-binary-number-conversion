extends Node3D

var selected_conversion: String = ""
var explanation_open: bool = false

func start_practice(conversion: String) -> void:
	selected_conversion = conversion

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
	$ExplanationBoard/Label3D.text = "TEST EXPLANATION"
