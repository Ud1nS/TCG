extends Card

func apply_effects(targets: Array[Node]) -> void:
	var kill_effect := KillAllUnit.new()
	kill_effect.execute(targets)
