extends Card

func apply_effects(targets: Array[Node]) -> void:
	var damage_effect := DamagePoint.new()
	damage_effect.amount = 25
	damage_effect.execute(targets)
