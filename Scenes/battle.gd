extends Node2D

@export var player_point: PlayerPoints

@onready var battle_ui: BattleUI = $BattleUI as BattleUI
@onready var player_handler: PlayerHandler = $PlayerHandler as PlayerHandler
@onready var player_2 = $Player2
@onready var player_3 = $Player3
@onready var player_4 = $Player4
@onready var battle = $"."
@onready var dice = $dice
@onready var ai_transition = $AiTransition
@onready var round_end_label = $RoundEndLabel


func _ready() -> void:
	# Normally, we would do this on a 'Run'
	# level so we keep our health, gold and deck
	# between battles.
	var new_stats: PlayerPoints = player_point.create_instance()
	battle_ui.player_point = new_stats
	player_handler.draw_cards(4)
	#Events.player_turn_ended.connect(player_handler.end_turn)
	Events.player1_turn_started.connect(player_handler.start_turn)
	Events.player2_turn_started.connect(_on_player2_turn_started)
	Events.player3_turn_started.connect(_on_player3_turn_started)
	Events.player4_turn_started.connect(_on_player4_turn_started)
	print("after event 1")
	start_battle(new_stats)


func start_battle(stats: PlayerPoints) -> void:
	print("START BATTLE")
	player_handler.start_battle(stats)
	
func _on_player2_turn_started():
	await get_tree().create_timer(1).timeout
	print("player 2 TURN")
	player_2.player_num = 2
	ai_action2(player_2.points)
	await get_tree().create_timer(4).timeout
	Events.point_per_turn_label.emit()
	Events.player3_turn_started.emit()
	
func _on_player3_turn_started():
	await get_tree().create_timer(1).timeout
	print("player 3 TURN")
	player_3.player_num = 3
	ai_action3(player_3.points)
	await get_tree().create_timer(4).timeout
	Events.point_per_turn_label.emit()
	Events.player4_turn_started.emit()

func _on_player4_turn_started():
	await get_tree().create_timer(1).timeout
	print("player 4 TURN")
	player_4.player_num = 4
	ai_action4(player_4.points)
	await get_tree().create_timer(4).timeout
	round_end_label.visible = true
	await get_tree().create_timer(1).timeout
	round_end_label.visible = false
	Events.point_per_turn_label.emit()
	Events.player1_turn_started.emit()

func ai_action2(player_point: PlayerPoints) -> void:
	var card = player_point.deck.draw_card()
	set_ai_transition(card)
	card.play_ai_2([battle],player_point)
	await get_tree().create_timer(4).timeout
	
	
func ai_action3(player_point: PlayerPoints) -> void:
	var card = player_point.deck.draw_card()
	set_ai_transition(card)
	card.play_ai_3([battle],player_point)
	await get_tree().create_timer(4).timeout
	
	
func ai_action4(player_point: PlayerPoints) -> void:
	var card = player_point.deck.draw_card()
	set_ai_transition(card)
	card.play_ai_4([battle],player_point)
	await get_tree().create_timer(4).timeout

func set_ai_transition(card : Card):
	ai_transition.update_image(card.image)
	ai_transition.update_name(card.id)
	ai_transition.update_tooltip(card.tooltip_text)
	ai_transition.visible = true
	dice.play()
	await get_tree().create_timer(2).timeout
	ai_transition.visible = false
