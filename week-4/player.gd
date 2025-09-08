extends CharacterBody2D


var speed = 300.0

var jump_vel = 0
var jump_max_vel = -380.0
var jump_build = 1000

var sprite_drop_max = 9

var acc = 0
var fric = 0

var base_acc = 600
var base_fric = 600

var interactables = []

var floor_checked = true

func _ready() -> void:
	acc = base_acc
	fric = base_fric
	
	$CanvasLayer/VBoxContainer/ProgressBar.max_value = Global.goal_rep

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		floor_checked = false
		$roll.stop()
		
		#$sprite/PlayerTempBottomOllie.show()
		#$sprite/PlayerTempBottom.hide()
		if velocity.y < -140:
			$sprite/PlayerTempBottomOllie.show()
			$sprite/PlayerTempBottom.hide()
		else:
			$sprite/PlayerTempBottomOllie.hide()
			$sprite/PlayerTempBottom.show()	
	



	if Input.is_action_pressed("crouch"):
		jump_vel = move_toward(jump_vel, jump_max_vel, jump_build * delta)
		if abs(jump_vel) > 0:
			$sprite/PlayerTempTop.position.y = (jump_vel / jump_max_vel) * sprite_drop_max

	if Input.is_action_just_released("crouch"):
		if is_on_floor():
			velocity.y = jump_vel
			$ollie.play()
		jump_vel = 0
		$sprite/PlayerTempTop.position.y = 0

	if is_on_floor():
		if floor_checked == false:
			floor_checked = true
			$land.play()
		$sprite/PlayerTempBottomOllie.hide()
		$sprite/PlayerTempBottom.show()
		
		if abs(velocity.x) > 10:
			$roll.volume_db = -80 + (abs(velocity.x) / speed * 80)
			if $roll.playing == false:
				$roll.play()
	
	if velocity.x != 0:
		if velocity.x > 0:
			for i in $sprite.get_children():
				i.flip_h = false
		else:
			for i in $sprite.get_children():
				i.flip_h = true
	
	#else:
		#jump_vel = 0
		#$sprite/PlayerTempTop.position.y = 0
	
	
	
	
	# Handle jump.
	#if is_on_floor():
		#if Input.is_action_just_pressed("jump"):
			#velocity.y = jump_vel
	#else:
		#if Input.jum

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = move_toward(velocity.x, speed * direction, acc * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, fric * delta)
	
	if interactables.size() != 0:
		$CanvasLayer/Label.show()
		if Input.is_action_just_pressed("int"):
			interactables[interactables.size() - 1].interact()
	else:
		$CanvasLayer/Label.hide()
	
	

	move_and_slide()
	
	$CanvasLayer/VBoxContainer/ProgressBar.value = Global.rep
	$CanvasLayer/VBoxContainer/ProgressBar/Label2.text = str(Global.rep) + "/" + str(Global.goal_rep)
	$CanvasLayer/TextureRect/Label.text = str(Global.paint_cans)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("interact"):
		interactables.append(body)
		print("added")


func _on_area_2d_body_exited(body: Node2D) -> void:
	if interactables.has(body): #interactables.find(body)
		interactables.erase(body)
