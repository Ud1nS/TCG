class_name PointUI
extends Control

@onready var point_container: HBoxContainer = $ContainerPointBall
@onready var point_number: Label = $PointNumber
@onready var player_name: Label = $PlayerName
@onready var point_per_turn: Label= $PointPerTurn


func update_point(point : Points):
	point_number.text = str(point.point)

func update_name(username : String):
	player_name.text = str(username)
	
func update_point_per_turn(player_point : PlayerPoints):
	var text1 : String
	if player_point.point_per_turn >= 0:
		text1 = "+" + str(player_point.point_per_turn)
		point_per_turn.set("theme_override_colors/font_color", 'green')
	else:
		text1 = str(player_point.point_per_turn)
		point_per_turn.set("theme_override_colors/font_color", 'red')
	point_per_turn.text = text1
	
