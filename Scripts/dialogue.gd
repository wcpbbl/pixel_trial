extends Control
class_name Dialogue
static var instance:Dialogue
@onready var label:Label =$Label
#每个文字显示的间隔时间
var speed:float = 0.0
#显示完文本后，对话框多久消失
var timer:float = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	instance=self
@export var blip_sfx:AudioStream
#按钮box
@onready var button_box:VBoxContainer = $VBoxContainer
#判断是菜单还是普通对话
var is_menu_mode:bool=false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !visible:
		return
	if label.visible_ratio<1:
		speed+=delta
			#每个文字间隔是0.1
		if speed>0.1:
			speed=0
			#显示下一个字符
			label.visible_characters+=3
			AudioManager.play_sfx(blip_sfx)

	#如果完全显示了文本
	else:
		if not is_menu_mode:
			timer+=delta
			#对话框三秒后消失
			if timer>3:
				hide_dialogue()

func hide_dialogue():
	timer=0
	is_menu_mode=false
	label.visible_ratio=0
	button_box.visible=false
	visible=false
	get_tree().paused=false
#显示文本
func show_text(text:String,have_buttons:bool=false):
	is_menu_mode=have_buttons
	button_box.visible=have_buttons
	timer=0
	#显示对话框文本
	label.text=text
	#设置显示的文本进度为0
	label.visible_characters = 0
	#显示对话框
	visible=true
	#打开菜单时景树暂停
	if have_buttons:
		get_tree().paused=true


func _on_upgrade_btn_pressed() -> void:
	#升级所需晶石随等级提升
	var need=20+(Weapon2.power-1)*10
	#先看武器有没有达到最大等级
	if Weapon2.power>=5:
		show_text("Whoa, slow down! Your weapon is already maxed out!",true)
	elif InventoryManagement.get_item_count("Crystal")>=need:
		#升级，用掉need个晶石
		InventoryManagement.remove_item("Crystal", need)
		EventManager.power_up.emit()
		show_text("Boom! Lv.%d unlocked. Now go poke some monsters!" % Weapon2.power, true)
		Tip.instance.show_tip("Weapon Power Up!")
	else:
		show_text("Nice try! Come back when you have %d Crystals."%need,true)


func _on_heal_btn_pressed() -> void:
	if InventoryManagement.get_item_count("Crystal")>=30:
		InventoryManagement.remove_item("Crystal", 30)
		show_text("Fresh as new! Try not to hug the monsters this time.",true)
		EventManager.heal_player.emit(100)
		Tip.instance.show_tip("HP Full!")
	else:
		show_text("Nice try! Come back when you have 30 Crystals.",true)

func _on_key_btn_pressed() -> void:
	if InventoryManagement.get_item_count("Key")>=1:
		show_text("You already have the Key! Why are you still staring at me?",true)
	elif InventoryManagement.get_item_count("Crystal")>=1314:
		show_text("1314 Crystals well spent! Here's your shiny Chest Key!",true)
		InventoryManagement.remove_item("Crystal", 1314)
		InventoryManagement.add_item("Key",1)
		Tip.instance.show_tip("Get the key!")
	else:
		show_text("Nice try! Come back when you have 1314 Crystals.",true)
		

func _on_cancel_btn_pressed() -> void:
	hide_dialogue()
