extends TextureButton
var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(score)


func _on_pressed() -> void:
	var score = score + 1
	print("hi")
