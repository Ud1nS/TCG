class_name BattleUI
extends CanvasLayer

@export var player_point: PlayerPoints : set = _set_player_point

@onready var hand: Hand = $Hand as Hand
@onready var mana_ui: ManaUI = $ManaUI as ManaUI
@onready var draw_card = $DrawCard
@onready var end_turn_button = $EndTurnButton

#@onready var end_turn_button: Button = %EndTurnButton


func _ready() -> void:
	Events.player_hand_drawn.connect(_on_player_hand_drawn)
	end_turn_button.pressed.connect(_on_end_turn_button_pressed)


func _set_player_point(value: PlayerPoints) -> void:
	player_point = value
	#print("gas")
	if mana_ui == null: 
		return
	if hand == null: 
		return
	mana_ui.points = player_point
	hand.player_points = player_point
	
func _on_player_hand_drawn() -> void:
	end_turn_button.disabled = false


func _on_end_turn_button_pressed() -> void:
	end_turn_button.disabled = true
	Events.player_turn_ended.emit()


