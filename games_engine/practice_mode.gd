extends Node3D

var selected_conversion: String = ""

func start_practice(conversion: String) -> void:
	selected_conversion = conversion
	print("Starting Practice Mode: ", selected_conversion)
