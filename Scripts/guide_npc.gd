extends AnimatedSprite2D
@onready var key_hint:AnimatedSprite2D=$KeyHint
var can_talk:bool=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact") and can_talk:
		Dialogue.instance.show_text("WASD: Move | U: Attack \n Q/E: Change Weapon | P: Bag\nTo win, find the treasure inside the chest!")


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		can_talk=true
		key_hint.visible=true


func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		can_talk=false
		key_hint.visible=false
