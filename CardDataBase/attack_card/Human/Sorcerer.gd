extends Card

func apply_effects(targets: Array[Node]) -> void:
	#await get_tree().create_timer(2).timeout
	var card_ui = load("res://Scenes/UI/card_on_board_ui.tscn")
	
	var instance = card_ui.instantiate()
	
	instance.summon_effect = 'kill_unit'
	instance.summon_target = 'all_enemy'
	instance.point_change = 0
	
	var cardimage = instance.get_node("CardBoardImage")
	cardimage.texture = load("res://assets/Attack Card/Sorcerer.png")
	targets[0].add_child(instance)
