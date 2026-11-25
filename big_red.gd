extends TextureButton
@onready var score = 0
const lines: Array[String] = [
	"hi",
	"im missing my texture :(",
	"rehigufjosdp"
	
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_E):
		TextBox.start_dialog(global_position,lines)

func _on_pressed() -> void:
	score = score + 1
	print(score)
