extends Control

@onready var card_image = $CardImage
@onready var card_name = $Panel/CardName
@onready var card_tooltip = $Panel/CardTooltip

# Called when the node enters the scene tree for the first time.
func update_image(image: Texture) -> void:
	card_image.texture = image
	
func update_name(text: String) -> void:
	card_name.text = text

func update_tooltip(text: String) -> void:
	card_tooltip.text = text
	
