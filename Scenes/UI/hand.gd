class_name Hand
extends HBoxContainer

const CARD_UI_SCENE := preload("res://Scenes/Card/card_ui.tscn")

@export var player_points: PlayerPoints
# Called when the node enters the scene tree for the first time.

var card_played_this_turn := 0
var max_card_in_hand : int = 6

func _ready() -> void:
	#Events.card_played.connect(_on_card_played)
	pass

func _on_card_played() -> void:
	#card_played_this_turn +=1
	pass
	
func add_card(card: Card) -> void:
	var new_card_ui := CARD_UI_SCENE.instantiate() as CardUI
	add_child(new_card_ui)
	new_card_ui.reparent_requested.connect(_on_card_ui_reparent_requested)
	new_card_ui.card = card
	new_card_ui.parent = self
	new_card_ui.player_points = player_points
	for cardui: CardUI in get_children():
		cardui.disabled = false

func discard_card(card: CardUI) -> void:
	card.queue_free()


func disable_hand() -> void:
	for card: CardUI in get_children():
		card.disabled = true

func enable_hand() -> void:
	for card: CardUI in get_children():
		card.disabled = false
		

func _on_card_ui_reparent_requested(child: CardUI) -> void:
	child.disabled = true
	child.reparent(self)
	child.set_deferred("disabled", false)
