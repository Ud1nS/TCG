class_name  PlayerBoard
extends HBoxContainer

@onready var player_card_board := $"."
@onready var summon_area = $BoardArea/SummonArea

# Called when the node enters the scene tree for the first time.
#func _ready():
	#await get_tree().create_timer(2).timeout
	#var card_ui = load("res://Scenes/Card/card_ui.tscn")
	#var instance = card_ui.instantiate()
	#get_node(".").add_child(instance)
	
func _on_child_entered_tree(node):
	#print("ENTER TREE")
	var player = node.get_parent().get_parent().get_parent()
	if node is HBoxContainer:
		#print(node.summon_effect)
		Events.point_per_turn_label.emit()
		player.set_point_per_turn(node.point_change)
		#print(player.player_summon)
		var enemy_target = player.get_tree().get_nodes_in_group('summon_board')
		#print(enemy_target)
		if node.summon_effect == 'kill_unit':
			if node.summon_target == 'all_enemy':
				for target in enemy_target:
					if(target != enemy_target[player.player_num-1]):
						var child = target.get_children()
						if len(child)>2:
							child[2].queue_free()
		Events.point_per_turn_label.emit()

func _on_child_exiting_tree(node):
	print("EXIT")
	var player = node.get_parent().get_parent().get_parent()
	var enemy_target = player.get_tree().get_nodes_in_group('player') + player.get_tree().get_nodes_in_group('enemy_player') 
	print(node)
	if node is HBoxContainer:
		print(node.summon_effect)
		if node.summon_effect == 'increment_point':
			player.set_point_per_turn(node.point_change * -1)
		elif node.summon_effect == 'decrement_point':
			for target in enemy_target:
				print(target)
				target.set_point_per_turn(node.point_change * -1)
		Events.point_per_turn_label.emit()
