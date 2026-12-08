extends StaticBody3D

@export var button_value: String = ""

signal button_pressed(value: String)

func press() -> void:
	button_pressed.emit(button_value)
