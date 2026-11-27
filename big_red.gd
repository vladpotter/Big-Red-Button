extends TextureButton
@onready var score = 0
var First_click = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_E):
		DialogueManager.show_dialogue_balloon(load("res://Button_Lines.dialogue"))


func _on_pressed() -> void:
	score = score + 1
	print(score)
