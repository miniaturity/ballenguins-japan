extends CharacterBody2D

var speed : float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float):
	var dir := Vector2.ZERO
	if Input.is_action_pressed("Left"):
		dir.x = -1
	if Input.is_action_pressed("Right"):
		dir.x = 1
		
