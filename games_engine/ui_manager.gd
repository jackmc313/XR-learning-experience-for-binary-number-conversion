
extends Control

var selected_mode: String = ""
@onready var main_menu = $MainMenu
@onready var conversion_selection = $ConversionSelection
@onready var how_to_play = $HowToPlay

func _ready() -> void:
	show_main_menu()

func show_main_menu() -> void:
	conversion_selection.visible = false
	main_menu.visible = true
	how_to_play.visible = false

	set_main_menu_buttons_disabled(true)
	await get_tree().create_timer(0.5).timeout
	set_main_menu_buttons_disabled(false)

func set_main_menu_buttons_disabled(value: bool) -> void:
	for button in main_menu.get_node("Panel/VBoxContainer").get_children():
		if button is Button:
			button.disabled = value

func show_conversion_selection(mode: String) -> void:
	selected_mode = mode
	how_to_play.visible = false
	main_menu.visible = false
	conversion_selection.visible = true
	set_conversion_buttons_disabled(true)
	await get_tree().create_timer(0.5).timeout
	set_conversion_buttons_disabled(false)

func show_how_to_play() -> void:
	main_menu.visible = false
	conversion_selection.visible = false
	how_to_play.visible = true
	
func set_conversion_buttons_disabled(value: bool) -> void:
	var grid = conversion_selection.get_node("Panel/VBoxContainer/CenterContainer/GridContainer")

	for button in grid.get_children():
		button.disabled = value

	conversion_selection.get_node("Panel/VBoxContainer/BackButton").disabled = value
