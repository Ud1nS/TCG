extends Card

func apply_effects(targets: Array[Node]) -> void:
	#await get_tree().create_timer(2).timeout
	var card_ui = load("res://Scenes/UI/card_on_board_ui.tscn")
	
	var instance = card_ui.instantiate()
	#card stat
	instance.summon_effect = 'increment_point'
	instance.summon_target = 'self'
	instance.point_change = 3
	
	var image = instance.get_node("CardBoardImage")
	image.texture = load("res://assets/Attack Card/healer.png")
	
	targets[0].add_child(instance)
