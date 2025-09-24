class_name ManaUI
extends Panel


@export var points: PlayerPoints : set = _set_mana_stats

@onready var mana_label: Label = $ManaLabel
@onready var draw_card = $"../DrawCard"

func _ready() -> void:
	points.mana = 4

func _set_mana_stats(value: PlayerPoints) -> void:	
	points = value
	
	if not points.point_changed.is_connected(_on_mana_changed):
		points.point_changed.connect(_on_mana_changed)

	if not is_node_ready():
		await ready
		
	_on_mana_changed()


func _on_mana_changed() -> void:
	mana_label.text = "%s/%s" % [points.mana, points.max_mana]
