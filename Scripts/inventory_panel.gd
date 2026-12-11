extends TextureRect
@onready var grid:GridContainer=$GridContainer

#物品名称与图标贴图的对应表
var item_icons: Dictionary = {
	"Crystal": preload("res://Images/crystal.png"),
	"Key": preload("res://Images/key.png"),
}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Inventory"):
		if visible:
			close_bag()
		else:
			open_bag()
func refresh_items():
	var slots=grid.get_children()
	#先清空所有格子
	for slot in slots:
		slot.get_node("Icon").texture=null
		slot.get_node("CountLabel").text=""
	var index:int=0
	for item_name in InventoryManagement.dic:
		if index>=slots.size():
			break
		var count=InventoryManagement.get_item_count(item_name)
		var slot=slots[index]
		slot.get_node("Icon").texture = item_icons.get(item_name, null)
		slot.get_node("CountLabel").text = str(count)
		index += 1
		print("物品名：", item_name, " -> 图标：", item_icons.get(item_name, null))

			
	
func close_bag():
	visible=false
	get_tree().paused=false
func open_bag():
	visible=true
	#暂停场景树
	get_tree().paused=true
	#将背包中的物品显示在格子里
	if visible:
		refresh_items()
	

func _on_texture_button_pressed() -> void:
	close_bag()
