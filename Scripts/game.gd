extends Control

@onready var texture_button: TextureButton = $TextureButton
@onready var potion: Sprite2D = $"CanvasLayer/Scientist+Table/Sprite2D4"
@onready var Text_Counter: RichTextLabel = $CanvasLayer/RichTextLabel
@onready var animation_player: AnimationPlayer = $"CanvasLayer/Scientist+Table/Sprite2D4/AnimationPlayer"

var Click_Count = 0
var Click_Multiplier = 1

func _on_texture_button_button_up() -> void:
	Click_Count += 1 * Click_Multiplier
	Text_Counter.text = "Potions Made: " + str(Click_Count)
	potion.texture = load("res://Aseprite_Art/potion_green.png")
	animation_player.play("Make Potion")
	await animation_player.animation_finished
	potion.texture = load("res://Aseprite_Art/potion_green_empty.png")

func _on_texture_button_mouse_entered() -> void:
	texture_button.self_modulate = Color(1,1,1)

func _on_texture_button_mouse_exited() -> void:
	texture_button.self_modulate = Color(0.314,0.314,0.314)

func _on_click_upgrade_button_up() -> void:
	Click_Multiplier += 1
