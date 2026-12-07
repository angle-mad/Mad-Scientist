extends Control

@onready var canvas_modulate: CanvasModulate = $TextureButton/CanvasModulate

@onready var Text_Counter: RichTextLabel = $CanvasLayer/RichTextLabel

var Click_Count = 0

func _on_texture_button_button_up() -> void:
	Click_Count += 1
	Text_Counter.text = "Potions Made: " + str(Click_Count)

func _on_texture_button_mouse_entered() -> void:
	canvas_modulate.hide()

func _on_texture_button_mouse_exited() -> void:
	canvas_modulate.show()
