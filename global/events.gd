extends Node

signal card_drag_started(card_ui: CardUI)
signal card_drag_ended(card_ui: CardUI)
signal card_aim_started(card_ui: CardUI)
signal card_aim_ended(card_ui: CardUI)
signal card_played(card: Card)
signal card_tooltip_requested(card: Card)
signal tooltip_hide_requested

# Player-related events
signal player_hand_drawn
signal player_hand_discarded
signal player_turn_ended
signal player_hit
signal player_died

signal point_per_turn_signal
signal point_per_turn_label

# Battle-related events
signal battle_over_screen_requested(username: String)

signal player_ai_turn(node: Node2D)
signal player1_turn_started
signal player2_turn_started
signal player3_turn_started
signal player4_turn_started
