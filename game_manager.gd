extends Node2D

@export var ScrollSpeed : float
@export var Map : Node2D
@export var Balloon : RigidBody2D

func _process(delta: float) -> void:
	Map.global_position.y += delta * ScrollSpeed
