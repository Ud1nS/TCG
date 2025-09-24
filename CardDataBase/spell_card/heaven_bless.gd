extends Card

func apply_effects(targets: Array[Node]) -> void:
	var damage_effect := ChangePointTurn.new()
	damage_effect.amount = 3
	damage_effect.execute(targets)
