extends Control

func _on_practice_button_pressed() -> void:
	get_parent().show_conversion_selection("practice")


func _on_challenge_button_pressed() -> void:
	get_parent().show_conversion_selection("challenge")

func _on_how_to_play_button_pressed() -> void:
	get_parent().show_how_to_play()

	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
