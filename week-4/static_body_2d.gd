extends StaticBody2D

var can_price = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("esc") and $"../CanvasLayer".visible:
		$"../CanvasLayer".hide()
		Global.in_menu = false

func interact():
	if Global.in_menu == false:
		$"../CanvasLayer".show()
		Global.in_menu = true


func _on_buy_paint_pressed() -> void:
	if Global.rep >= %paintSpinBox.value * can_price:
		Global.paint_cans += %paintSpinBox.value
		%paintSpinBox.value = 0



func _on_button_pressed() -> void:
	$"../CanvasLayer".hide()
	Global.in_menu = false


func _on_paint_spin_box_value_changed(value: float) -> void:
	$"../CanvasLayer/PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/Label".text = "(rep cost: " + str(int(can_price * value)) + ")"
