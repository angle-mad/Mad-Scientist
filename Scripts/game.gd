extends Control

@onready var Text_Counter: RichTextLabel = $CanvasLayer/RichTextLabel

var Click_Count = 0

func _on_texture_button_button_up() -> void:
	Click_Count += 1
	Text_Counter.text = "Potions Made: " + str(Click_Count)
