extends Node
#已经设置了自动加载就不需要class_name和instance属性
#其他脚本直接调用InventoryManagement.addItem()...
#static var instance:InventoryManagement
#背包字典
var dic:Dictionary = {}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

#添加物品
func add_item(name,count):
	if dic.has(name):
		dic[name]+=count
	else:
		dic[name]=count
		
#获取物品个数
func get_item_count(name):
	return dic.get(name,0)
#删除物品
func remove_item(name,count):
	if dic.has(name):
		dic[name]-=count
		if dic[name]<=0:
			dic.erase(name)
#清空背包
func clear_all():
	dic.clear()
			
