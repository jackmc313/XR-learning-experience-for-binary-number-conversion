extends Node3D

@export var digit_type: String = "Binary"

var current_value: int = 0

@onready var digit_label: Label3D = $NumberLabel2

func _ready() -> void:
	update_display()

func increase() -> void:
	var max_value = 1

	if digit_type == "Decimal":
		max_value = 9
	elif digit_type == "Hexadecimal":
		max_value = 15

	current_value = (current_value + 1) % (max_value + 1)
	update_display()

func decrease() -> void:
	var max_value = 1

	if digit_type == "Decimal":
		max_value = 9
	elif digit_type == "Hexadecimal":
		max_value = 15

	current_value = (current_value - 1 + max_value + 1) % (max_value + 1)
	update_display()

func update_display() -> void:
	if digit_type == "Hexadecimal":
		digit_label.text = "0123456789ABCDEF".substr(current_value, 1)
	else:
		digit_label.text = str(current_value)


func _on_increase_button_pressed(value: String) -> void:
	pass # Replace with function body.


func _on_decrease_button_pressed(value: String) -> void:
	pass # Replace with function body.
