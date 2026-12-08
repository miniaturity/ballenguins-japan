extends Node2D

@export var ScrollSpeed : float
@export var Map : Node2D

func _process(delta: float) -> void:
	Map.position.y += delta * ScrollSpeed
