extends Area2D
@export var big_red: TextureButton
@export var uncle_elwood: TextureButton
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: CharacterBody2D) -> void:
	#big_red.score = uncle_elwood.Score_save
	get_tree().change_scene_to_file("res://player_area.tscn")
	
