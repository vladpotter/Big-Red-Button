extends Node2D
@export var score: TextureButton



func _ready() -> void:
	pass


func _process(delta: float) -> void:
	$Label.text = "Money: " + str($"../Button".score)
	
