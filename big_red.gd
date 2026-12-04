extends TextureButton
@onready var score = 0
var Dialogue_Start = false
var Dialogue_Elwood_Meet
var elwood = false
var texture = 0
var lose = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(elwood)
	if score >= 1 and not Dialogue_Start:
		Dialogue_Start = true
		DialogueManager.show_dialogue_balloon(load("res://Button_Lines.dialogue"), "start")
	if score >= 20 and not Dialogue_Elwood_Meet:
		Dialogue_Elwood_Meet = true
		DialogueManager.show_dialogue_balloon(load("res://Button_Lines.dialogue"), "Uncle_Elwood")
	if score >= 20:
		elwood = true
	
	if texture == 1:
		get_tree().change_scene_to_file("res://winscreen.tscn")
	
	if texture == 2:
		get_tree().change_scene_to_file("res://death.tscn")

func _on_pressed() -> void:
	score = score + 1
	print(score)
