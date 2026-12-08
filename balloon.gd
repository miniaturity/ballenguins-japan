extends RigidBody2D

@export var height := 10.0
@export var min_height := 0.5
@export var max_height := 4
var Y_Velocity := 0.00 
@export var gravity = -0.5

var hitVelocity : Vector2

func _physics_process(delta: float):
	Y_Velocity += gravity * delta
	height += Y_Velocity * delta
	height = clampf(height,min_height,max_height)
	print(height)
	if height > 1:
		gravity_scale = -0.2
		scale = Vector2(height,height)

	gravity_scale = -0.5 if (height > 2) else 0.5
	
	$Hitbox.monitoring = height < 2.0
	set_collision_mask_value(1, height < 2.0)

func _on_hitbox_area_entered(area: Area2D):
	Y_Velocity = 1
