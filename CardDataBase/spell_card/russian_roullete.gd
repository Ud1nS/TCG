extends Card

func apply_effects(targets: Array[Node]) -> void:
	var kill_effect := KillRandomUnit.new()
	kill_effect.execute(targets)
