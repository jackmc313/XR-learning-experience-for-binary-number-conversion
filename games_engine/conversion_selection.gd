
extends Control

var selected_conversion: String = ""

func select_conversion(conversion: String) -> void:
	selected_conversion = conversion

	var ui_manager = get_parent()
	var xr_origin = get_tree().current_scene.get_node("XROrigin3D")

	xr_origin.show_game_mode(
		ui_manager.selected_mode,
		selected_conversion
	)

func _on_binary_to_decimal_pressed() -> void:
	select_conversion("Binary to Decimal")

func _on_decimal_to_binary_pressed() -> void:
	select_conversion("Decimal to Binary")

func _on_binary_to_hex_pressed() -> void:
	select_conversion("Binary to Hexadecimal")

func _on_hex_to_binary_pressed() -> void:
	select_conversion("Hexadecimal to Binary")

func _on_decimal_to_hex_pressed() -> void:
	select_conversion("Decimal to Hexadecimal")

func _on_hex_to_decimal_pressed() -> void:
	select_conversion("Hexadecimal to Decimal")

func _on_back_button_pressed() -> void:
	get_parent().show_main_menu()
