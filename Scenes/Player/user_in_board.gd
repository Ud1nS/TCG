class_name Player
extends Node2D

@export var points: PlayerPoints : set = set_user_point

@onready var player_point: PointUI = $PlayerBoard/PlayerBarUI

var player_summon = []
var player_num: int = 1
	
func _ready():
	
	Events.point_per_turn_signal.connect(point_change_start_turn)
	Events.point_per_turn_label.connect(update_points_per_turn)
	#Events.player_ai_turn.connect(set_player_ai)
	
func set_user_point(value: PlayerPoints) -> void:
	points = value.create_instance()
	
	if not points.point_changed.is_connected(update_points):
		points.point_changed.connect(update_points)

		#print(points.username)
		
		#update_name()
	
	update_player()
	
	if not points is PlayerPoints: 
		return
	if not is_inside_tree(): 
		await ready
	update_names()
	update_points_per_turn()


func update_player() -> void:
	if not points is PlayerPoints: 
		return
	if not is_inside_tree(): 
		await ready

	update_points()
	update_points_per_turn()
	
#func increase_point(point_inc: int)-> void:
	#points.increase_point(point_inc)	
	
func update_points() -> void:
	player_point.update_point(points)
	#print(points.username)
	#print(points.point)
	if points.point == 25:
		print(points.username + "VICTORY")
		Events.battle_over_screen_requested.emit(points.username)
		
		await get_tree().create_timer(5).timeout
		get_tree().change_scene_to_packed(load("res://main_menu/main_menu.tscn"))

func update_names() -> void:
	player_point.update_name(points.username)

func update_points_per_turn() -> void:
	#print("point_per_turn", points.point_per_turn)
	player_point.update_point_per_turn(points)
	
func increase_points(num: int) -> void:
	points.increase_point(num)
	
func decrease_points(num: int) -> void:
	#print("decrease_point user")
	points.decrease_point(num)
	
func set_point_per_turn(num: int) -> void:
	points.point_per_turn += num
	
func point_change_start_turn() -> void:
	increase_points(points.point_per_turn)
	
#AI ENEMY

