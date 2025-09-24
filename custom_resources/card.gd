class_name Card
extends Resource

enum Type {LEADER, UNIT, SPELL}
enum Target {ENEMY_POINT,SELF_POINT, ENEMY_SUMMON , ALL_ENEMIES, EVERYONE, SUMMON}

@export_group("Card Attributes")
@export var id: String
@export var type: Type
@export var target: Target
@export var cost: int

@export_group("Card Visuals")
@export var image: Texture
@export_multiline var tooltip_text: String

var rng = RandomNumberGenerator.new()

func _get_targets(targets: Array[Node]) -> Array[Node]:
	if not targets:
		return []
	print("target:", targets)
	var tree := targets[0].get_tree()
	match target:
		Target.SUMMON:
			#print(tree.get_nodes_in_group("summon_board"))
			return tree.get_nodes_in_group("summon_board")
		Target.ENEMY_SUMMON:
			#print(tree.get_nodes_in_group("summon_board"))
			var temp = tree.get_nodes_in_group("summon_board")
			print(temp)
			return [temp[1],temp[2],temp[3]]
		Target.ENEMY_POINT: 
			#@print("ME")
			#print(tree.get_nodes_in_group("enemy_player"))
			return tree.get_nodes_in_group("enemy_player")
		Target.SELF_POINT:
			#print(tree.get_nodes_in_group("player"))
			return tree.get_nodes_in_group("player")
		Target.ALL_ENEMIES:
			return tree.get_nodes_in_group("enemy_player")
		Target.EVERYONE:
			return tree.get_nodes_in_group("player") + tree.get_nodes_in_group("enemy_player")
		_:
			return []
			
func _get_targets_ai2(targets: Array[Node]) -> Array[Node]:
	if not targets:
		return []
	#print("target:", targets)
	var tree := targets[0].get_tree()
	#print(tree)
	var all_enemies = tree.get_nodes_in_group("player") + tree.get_nodes_in_group("player4") + tree.get_nodes_in_group("player3")
	print(all_enemies)
	match target:
		Target.SUMMON:
			#print(tree.get_nodes_in_group("summon_board"))
			var node = tree.get_nodes_in_group("summon_board")
			node[0] = node[1]
			return node
		Target.ENEMY_SUMMON:
			#print(tree.get_nodes_in_group("summon_board"))
			var temp = tree.get_nodes_in_group("summon_board")
			print(temp)
			return [temp[0],temp[2],temp[3]]
		Target.ENEMY_POINT: 
			var choosen_player = all_enemies[get_random_player()]
			print(choosen_player)
			return [choosen_player]
		Target.SELF_POINT:
			#print(tree.get_nodes_in_group("player"))
			return tree.get_nodes_in_group("player2")
		Target.ALL_ENEMIES:
			return all_enemies
		Target.EVERYONE:
			return tree.get_nodes_in_group("player") + tree.get_nodes_in_group("enemy_player")
		_:
			return []

func _get_targets_ai3(targets: Array[Node]) -> Array[Node]:
	if not targets:
		return []
	#print("target:", targets)
	var tree := targets[0].get_tree()
	#print(tree)
	var all_enemies = tree.get_nodes_in_group("player") + tree.get_nodes_in_group("player4") + tree.get_nodes_in_group("player2")
	print(all_enemies)
	match target:
		Target.SUMMON:
			#print(tree.get_nodes_in_group("summon_board"))
			var node = tree.get_nodes_in_group("summon_board")
			node[0] = node[2]
			return node
		Target.ENEMY_SUMMON:
			var temp = tree.get_nodes_in_group("summon_board")
			return [temp[0],temp[1],temp[3]]
		Target.ENEMY_POINT: 
			var choosen_player = all_enemies[get_random_player()]
			print(choosen_player)
			return [choosen_player]
		Target.SELF_POINT:
			return tree.get_nodes_in_group("player3")
		Target.ALL_ENEMIES:
			return all_enemies
		Target.EVERYONE:
			return tree.get_nodes_in_group("player") + tree.get_nodes_in_group("enemy_player")
		_:
			return []

func _get_targets_ai4(targets: Array[Node]) -> Array[Node]:
	if not targets:
		return []
	#print("target:", targets)
	var tree := targets[0].get_tree()
	#print(tree)
	var all_enemies = tree.get_nodes_in_group("player") + tree.get_nodes_in_group("player2") + tree.get_nodes_in_group("player3")
	match target:
		Target.SUMMON:
			#print(tree.get_nodes_in_group("summon_board"))
			var node = tree.get_nodes_in_group("summon_board")
			node[0] = node[3]
			return node
		Target.ENEMY_SUMMON:
			#print(tree.get_nodes_in_group("summon_board"))
			var temp = tree.get_nodes_in_group("summon_board")
			#print(temp)
			return [temp[0],temp[2],temp[1]]
		Target.ENEMY_POINT: 
			var choosen_player = all_enemies[get_random_player()]
			return [choosen_player]
		Target.SELF_POINT:
			return tree.get_nodes_in_group("player4")
		Target.ALL_ENEMIES:
			return all_enemies
		Target.EVERYONE:
			return tree.get_nodes_in_group("player") + tree.get_nodes_in_group("enemy_player")
		_:
			return []

func play(targets: Array[Node], char_stats: PlayerPoints) -> void:
	Events.card_played.emit(self)
	char_stats.mana -= cost
	apply_effects(_get_targets(targets))

func play_ai_2(targets: Array[Node], char_stats: PlayerPoints) -> void:
	Events.card_played.emit(self)
	char_stats.mana -= cost
	apply_effects(_get_targets_ai2(targets))

func play_ai_3(targets: Array[Node], char_stats: PlayerPoints) -> void:
	Events.card_played.emit(self)
	char_stats.mana -= cost
	apply_effects(_get_targets_ai3(targets))

func play_ai_4(targets: Array[Node], char_stats: PlayerPoints) -> void:
	Events.card_played.emit(self)
	char_stats.mana -= cost
	apply_effects(_get_targets_ai4(targets))

func get_random_player() -> int :
	var my_random_number = rng.randi_range(0, 2)
	return my_random_number
	
func apply_effects(_targets: Array[Node]) -> void:
	pass
	
