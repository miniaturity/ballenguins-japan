extends CharacterBody2D

@export var speed : float
@export var maxHorizontal : float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float):
	var dir := Vector2.ZERO
	if Input.is_action_pressed("Left") and position.x > -maxHorizontal:
		dir.x = -1
	if Input.is_action_pressed("Right") and position.x < maxHorizontal:
		dir.x = 1
	velocity = dir * speed
	move_and_slide()
		


func _on_hitbox_area_entered(area: Area2D) -> void:
	print("Dead")
