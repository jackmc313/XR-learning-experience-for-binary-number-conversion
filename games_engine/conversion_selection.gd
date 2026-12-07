extends Control

var selected_conversion: String = ""

func _on_binary_to_decimal_pressed() -> void:
	selected_conversion = "Binary to Decimal"
	print(selected_conversion)

func _on_decimal_to_binary_pressed() -> void:
	selected_conversion = "Decimal to Binary"
	print(selected_conversion)

func _on_binary_to_hex_pressed() -> void:
	selected_conversion = "Binary to Hexadecimal"
	print(selected_conversion)

func _on_hex_to_binary_pressed() -> void:
	selected_conversion = "Hexadecimal to Binary"
	print(selected_conversion)

func _on_decimal_to_hex_pressed() -> void:
	selected_conversion = "Decimal to Hexadecimal"
	print(selected_conversion)

func _on_hex_to_decimal_pressed() -> void:
	selected_conversion = "Hexadecimal to Decimal"
	print(selected_conversion)

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://games_engine/main_menu.tscn")
