extends Resource
class_name TurnManager

enum {PLAYER1_TURN, PLAYER2_TURN, PLAYER3_TURN, PLAYER4_TURN}

var turn : set = set_turn

signal player1_turn_started()
signal player2_turn_started()
signal player3_turn_started()
signal player4_turn_started()

func set_turn(value):
	turn = value
	match turn:
		PLAYER1_TURN: emit_signal("player1_turn_started")
		PLAYER2_TURN: emit_signal("player2_turn_started")
		PLAYER3_TURN: emit_signal("player3_turn_started")
		PLAYER4_TURN: emit_signal("player4_turn_started")
