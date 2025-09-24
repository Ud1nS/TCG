extends Card

func apply_effects(targets: Array[Node]) -> void:
	#await get_tree().create_timer(2).timeout
	var card_ui = load("res://Scenes/UI/card_on_board_ui.tscn")
	
	var instance = card_ui.instantiate()
	
	instance.summon_effect = 'decrement_point'
	instance.summon_target = 'all_enemy'
	instance.point_change = -1
	
	var cardimage = instance.get_node("CardBoardImage")
	cardimage.texture = load("res://assets/Attack Card/Avaritia.png")
	targets[0].add_child(instance)
	var player = instance.get_parent().get_parent().get_parent()
	var enemy_target = player.get_tree().get_nodes_in_group('player') + player.get_tree().get_nodes_in_group('enemy_player') 
	player.set_point_per_turn(instance.point_change*-1)
	#print(player)
	for target in enemy_target:
		#print(target)
		target.set_point_per_turn(instance.point_change)
