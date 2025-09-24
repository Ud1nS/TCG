class_name OptionsMenu
extends Control
@onready var audio_stream_player_2d = $AudioStreamPlayer2D
@onready var back_button = $MarginContainer/VBoxContainer/back_button as Button

signal back_options_menu

func _ready ():
	back_button.button_down.connect(on_back_pressed)
	set_process(false)

func on_back_pressed() -> void:
	audio_stream_player_2d.play()
	back_options_menu.emit()
	set_process(false)

