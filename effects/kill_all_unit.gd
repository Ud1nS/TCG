class_name KillAllUnit
extends Effect

var amount := 0

func execute(targets: Array[Node]) -> void:
	#print(targets)
	for target in targets:
		if not target:
			continue
		if target is HBoxContainer:
			#print(targets[my_random_number])
			var childs = target.get_children()
			if len(childs)>2:
				childs[2].queue_free()
				#targets[my_random_number].queue_free()
