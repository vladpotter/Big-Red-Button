extends MarginContainer

@onready var label = $MarginContainer/Label
@onready var timer = $LetterTime
const maxwidth = 256
var text = ""
var letters = 0
var letterTime = 0.03
var spaceTime = 0.06
var puncTime = 0.2

signal finished_displaying()

func displayText(text_to_display: String):
	text = text_to_display
	label.text = text_to_display
	
	await resized
	custom_minimum_size.x = min(size.x, maxwidth)
	
	if size.x > maxwidth:
		label.autowrap_mode = TextServer.AUTOWRAP_WORD
		await resized # x
		await resized # y
		custom_minimum_size.y = size.y
		
	global_position.x -= size.x / 2 
	global_position.y -= size.y + 24
	
	label.text = ""
	_display_letter()

func _display_letter():
	label.text += text[letters]
	letters += 1
	if letters >= text.length():
		finished_displaying.emit()
		return
		
	match text[letters]:
		".", ",","?","!":
			timer.start(puncTime)
		" ":
			timer.start(spaceTime)
		_:
			timer.start(letterTime)

func _on_letter_time_timeout() -> void:
	_display_letter()
