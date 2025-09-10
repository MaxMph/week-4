extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var paint: int = 0

var working = false

@export var art: Texture
enum art_types {tag, throwie, piece}
@export var art_type: art_types

func _physics_process(delta: float) -> void:
	
	if paint > 0:
		working = true
	
	if Input.is_action_just_pressed("esc") and $CanvasLayer.visible:
		$CanvasLayer.hide()
		Global.in_menu = false
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	## Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
#
	## Get the input direction and handle the movement/deceleration.
	## As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if working and !$Timer.is_stopped() == false and paint > 0:
		$Timer.start()
		paint -= 1
	
	move_and_slide()

func interact():
	print("asdfasdfag")
	if Global.in_menu == false:
		$CanvasLayer.show()
		Global.in_menu = true
	#working = true


func _on_timer_timeout() -> void:
	
	var new_art = Sprite2D.new()
	new_art.texture = art
	new_art.self_modulate = Color(randf(), randf(), randf())
	new_art.position += Vector2(randi_range(-100, 100), randi_range(-100, 100))
	add_child(new_art)
	print("ended")
	match art_type:
		art_types.tag: Global.rep += 10
		art_types.throwie: Global.rep += 100
		art_types.piece: Global.rep += 1000
	
		#$Timer.start()
	$CanvasLayer/PanelContainer/MarginContainer/VBoxContainer/Label.text = " Paint: " + str(paint)


func _on_give_paint_pressed() -> void:
	if Global.paint_cans >= %paintSpinBox.value:
		Global.paint_cans -= %paintSpinBox.value
		paint += %paintSpinBox.value
		%paintSpinBox.value = 0
		$CanvasLayer/PanelContainer/MarginContainer/VBoxContainer/Label.text = " Paint: " + str(paint)


func _on_button_pressed() -> void:
	$CanvasLayer.hide()
	Global.in_menu = false
