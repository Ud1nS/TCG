class_name MainMenu
extends Control

@onready var play_button = $MarginContainer/HBoxContainer/VBoxContainer/play_button as Button
@onready var settings_button = $MarginContainer/HBoxContainer/VBoxContainer/settings_button as Button
@onready var quit_button = $MarginContainer/HBoxContainer/VBoxContainer/exit_button as Button
@onready var settings = $settings as OptionsMenu
@onready var margin_container = $MarginContainer
@onready var soundbutton = $soundbutton
@onready var start_game = preload("res://Scenes/battle.tscn") as PackedScene

func _ready():
	handle_signals()

func on_start_pressed_finished() -> void :
	soundbutton.play()
	get_tree().change_scene_to_packed(start_game)

func on_settings_pressed() -> void:
	soundbutton.play()
	margin_container.visible = false
	settings.set_process(true)
	settings.visible = true

func on_back_options_menu() -> void:
	margin_container.visible = true
	settings.visible = false

func on_quit_pressed() -> void:
	soundbutton.play()
	get_tree().quit()

func handle_signals() -> void:
	play_button.button_down.connect(on_start_pressed_finished)
	settings_button.button_down.connect(on_settings_pressed)
	quit_button.button_down.connect(on_quit_pressed)
	settings.back_options_menu.connect(on_back_options_menu)


