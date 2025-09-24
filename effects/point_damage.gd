class_name DamagePoint
extends Effect

var amount := 0

func execute(targets: Array[Node]) -> void:
	#print(targets)
	for target in targets:
		if not target:
			continue
		if target is Player:
			#print("DAMAGEPOINT")
			target.decrease_points(amount)
