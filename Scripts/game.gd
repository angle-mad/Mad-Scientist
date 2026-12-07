extends Control

@onready var texture_button: TextureButton = $TextureButton
@onready var potion: Sprite2D = $"CanvasLayer/Scientist+Table/Sprite2D4"
@onready var Text_Counter: RichTextLabel = $CanvasLayer/RichTextLabel
@onready var animation_player: AnimationPlayer = $"CanvasLayer/Scientist+Table/Sprite2D4/AnimationPlayer"
const POTION_GREEN = preload("uid://dli55yx1qni63")
const POTION_GREEN_EMPTY = preload("uid://da3nq6ixxaoo3")
@onready var click_upgrade: MenuButton = $Click_Upgrade
@onready var cant_purchase: RichTextLabel = $CanvasLayer/cant_purchase
@onready var cant_purch_anim: AnimationPlayer = $CanvasLayer/cant_purchase/cant_purch_anim
@onready var upgrade_lvls: RichTextLabel = $CanvasLayer/Upgrade_Lvls

var cm = 1
var cc = 0

const cm_val = 1
const cc_val = 10

func _ready():
	cant_purchase.self_modulate.a = 0.0
	click_upgrade.get_popup().id_pressed.connect(_on_item_pressed)

func _on_texture_button_button_up() -> void:
	cc += 1 * cm
	Text_Counter.text = "Potions Made: " + str(cc)
	potion.texture = POTION_GREEN
	animation_player.play("Make Potion")
	await animation_player.animation_finished
	potion.texture = POTION_GREEN_EMPTY

func _on_texture_button_mouse_entered() -> void:
	texture_button.self_modulate = Color(1,1,1)

func _on_texture_button_mouse_exited() -> void:
	texture_button.self_modulate = Color(0.314,0.314,0.314)

func _on_item_pressed(id: int) -> void:
	if id == 0 && cc >= cc_val:
		cc -= cc_val
		cm += cm_val
	elif id == 1 && cc >= cc_val * 5 :
		cc -= (cc_val * 5)
		cm += (cm_val * 5)
	else:
		_rejection()
	upgrade_lvls.text = "Upgrades:\nMultiplier\nx" + str(cm)
	Text_Counter.text = "Potions Made: " + str(cc)

func _rejection():
	cant_purch_anim.stop()
	cant_purch_anim.play("turn_invisble")
