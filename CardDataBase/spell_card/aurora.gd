extends Card

func apply_effects(targets: Array[Node]) -> void:
	#print("addpoint")
	var grant_effect := GrantPoint.new()
	grant_effect.amount = 10
	grant_effect.execute(targets)
