extends AnimatedSprite2D
var can_talk=false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#当玩家按下交互键
	if Input.is_action_just_pressed("interact") and can_talk:
		Dialogue.instance.show_text("Got shiny Crystals? Let's make a deal!", true)
		

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "PlayerBodyArea2D":
		can_talk=true


func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.name == "PlayerBodyArea2D":
		can_talk=false
