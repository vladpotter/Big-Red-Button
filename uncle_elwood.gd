extends TextureButton
@export var big_red: TextureButton
var Save_score
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if big_red.elwood == true:
		show()
	if big_red.elwood == false:
		hide()


func _on_pressed() -> void:
	big_red.score = Save_score
	get_tree().change_scene_to_file("res://platformer_area.tscn")
