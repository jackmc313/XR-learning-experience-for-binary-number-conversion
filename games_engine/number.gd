extends Node3D

var current_value: int = 0
var digit_type: String = "Decimal"

@onready var digit_label: Label3D = $NumberLabel2

func _ready() -> void:
	update_display()

func increase() -> void:
	current_value = (current_value + 1) % 256
	update_display()
	get_parent().get_parent().update_result()

func decrease() -> void:
	current_value = (current_value - 1 + 256) % 256
	update_display()
	get_parent().get_parent().update_result()

func update_display() -> void:
	match digit_type:
		"Binary":
			digit_label.text = String.num_int64(current_value, 2).pad_zeros(8)
		"Hexadecimal":
			digit_label.text = String.num_int64(current_value, 16).to_upper().pad_zeros(2)
		_:
			digit_label.text = str(current_value)

func _on_increase_button_pressed(value: String) -> void:
	increase()

func _on_decrease_button_pressed(value: String) -> void:
	decrease()
