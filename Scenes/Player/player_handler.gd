class_name PlayerHandler
extends Node

const HAND_DRAW_INTERVAL := 0.25
const HAND_DISCARD_INTERVAL := 0.25

@export var hand: Hand
@onready var draw = $"../Draw"
@onready var setart = $"../setart"
@onready var draw_card_button = $"../BattleUI/DrawCard"
@onready var end_turn_button = $"../BattleUI/EndTurnButton"
@onready var dice = $"../dice"

var player: PlayerPoints

func start_battle(player_point: PlayerPoints) -> void:
	setart.play()
	player = player_point
	player.draw_pile = player.deck.duplicate(true)
	player.draw_pile.shuffle()
	player.discard = CardPile.new()
	start_turn()


func start_turn() -> void:
	player.reset_mana()
	Events.point_per_turn_signal.emit()
	end_turn_button.disabled = false
	draw_card_button.disabled = false
	
	hand.enable_hand()
	#draw_cards(player.cards_per_turn)

func end_turn() -> void:
	print("end turn")
	hand.disable_hand()
	Events.point_per_turn_label.emit()
	end_turn_button.disabled = true
	draw_card_button.disabled = true
	
func draw_card() -> void:
	if player.draw_pile.empty():
		player.draw_pile = load("res://Scenes/Player/Startup Resource/card_deck_start.tres")
		player.draw_pile.shuffle()
	hand.add_card(player.draw_pile.draw_card())


func draw_cards(amount: int) -> void:
	var tween := create_tween()
	for i in range(amount):
		tween.tween_callback(draw_card)
		tween.tween_interval(HAND_DRAW_INTERVAL)
	
	tween.finished.connect(
		func(): Events.player_hand_drawn.emit()
	)


func _on_draw_card_pressed() -> void:
	draw.play()
	#print(player.mana)
	if player.mana >= 2:
		#print("drawcarddisable")
		draw_card()
		player.mana -= 2
	if player.mana<2 :
		draw_card_button.disabled = true
	#print(player.mana)


func _on_end_turn_button_pressed():
	#print("end turn pressed")
	draw.play()
	end_turn()
	Events.player2_turn_started.emit()
	dice.play()
