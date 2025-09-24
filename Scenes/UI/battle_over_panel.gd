class_name BattleOverPanel
extends Panel


@onready var label : Label = $VBoxContainer/Label

func _ready() -> void:
	Events.battle_over_screen_requested.connect(show_screen)


func show_screen(text: String) -> void:
	label.text = text + " WIN"
	show()
	get_tree().paused = true


