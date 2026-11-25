extends TextureButton
@onready var score = 0
const lines: Array[String] = [
	"theriuhteruithehrutertihureuhihueirtuhiertuhierthuriteerthuiiuhert",
	
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_E):
		Singletondialogue.start_dialog(global_position,lines)

func _on_pressed() -> void:
	score = score + 1
	print(score)
