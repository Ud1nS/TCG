class_name KillRandomUnit
extends Effect

var amount := 0

func execute(targets: Array[Node]) -> void:
	#print(targets)
	for target in targets:
		if not target:
			continue
		if target is HBoxContainer:
			var rng = RandomNumberGenerator.new()
			var my_random_number = rng.randi_range(0, 2)
			#print(targets[my_random_number])
			var childs = targets[my_random_number].get_children()
			if len(childs)>2:
				childs[2].queue_free()
				break
				#targets[my_random_number].queue_free()
