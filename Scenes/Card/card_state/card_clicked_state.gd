extends CardState
@onready var release_cards = $"../../release_cards"

func enter() -> void:
	card_ui.drop_point_detector.monitoring = true


func on_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		release_cards.play()
		transition_requested.emit(self, CardState.State.DRAGGING)
