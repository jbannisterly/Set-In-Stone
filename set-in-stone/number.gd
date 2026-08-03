extends Control

var button_template = preload("res://digit.tscn")

var buttons: Array[TextureButton]
var current_score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_score(0)
	get_window().size_changed.connect(update_positions)
	pass # Replace with function body.

func update_positions() -> void:

	
	var centre_x = DisplayServer.window_get_size().x / 2
	
	print(centre_x)
	
	var iterator = 0
	for button in buttons:
		button.position = Vector2(centre_x + (float(buttons.size()) / 2 - iterator - 1) * 120, 0)
		iterator += 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func create_digit(index: int) -> void:
	var new_button = button_template.instantiate()
	new_button.position = Vector2(500 - index * 100, 0)
	add_child(new_button)
	buttons.append(new_button)
	update_positions()


func set_score(new_score: int) -> void:
	if new_score == 0:
		reset_score()
	else:
		var score_copy = new_score
		var i = 0
	
		for button in buttons:
			var value = score_copy % 10
			score_copy /= 10
			buttons[i].animate_to_letter(str(value))
			i += 1
	
		while score_copy > 0:
			var value = score_copy % 10
			score_copy /= 10
			create_digit(buttons.size())
			buttons[i].animate_to_letter(str(value))
			i += 1
	
func reset_score() -> void:
	for button in buttons:
		remove_child(button)
	buttons.clear()
	create_digit(0)
	buttons[0].animate_to_letter("0")
	update_positions()

	pass

		
