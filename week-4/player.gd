extends CharacterBody2D


var speed = 300.0
const jump_vel = -300.0

var acc = 0
var fric = 0

var base_acc = 600
var base_fric = 600

var interactables = []

func _ready() -> void:
	acc = base_acc
	fric = base_fric

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_vel

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = move_toward(velocity.x, speed * direction, acc * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, fric * delta)
	
	if interactables.size() != 0:
		$CanvasLayer/Label.show()
		if Input.is_action_just_pressed("int")
		interactables[interactables.size() - 1]
	else:
		$CanvasLayer/Label.hide()
	

	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("interact"):
		interactables.append(body)
		print("added")


func _on_area_2d_body_exited(body: Node2D) -> void:
	if interactables.has(body): #interactables.find(body)
		interactables.erase(body)
