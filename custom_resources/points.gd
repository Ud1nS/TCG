class_name Points
extends Resource

signal point_changed

@export var starting_point := 0

var point: int : set = set_point

func set_point(value : int) -> void:
	point = clampi(value, 0, 25)
	point_changed.emit()
	
func decrease_point(amount : int) -> void:
	print(amount)
	self.point = self.point - amount
	print(self.point)

func increase_point(amount : int) -> void:
	#print(amount)
	self.point += amount
	#print(self.point)
	
func create_instance() -> Resource:
	var instance: Points = self.duplicate()
	instance.point = starting_point
	return instance
