extends TextureRect
@export var speed = -6


func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	position.x += speed * delta
