extends Control

var letter = preload("res://letter.tscn")
@export var score_display: Node
@export var submit_button: TextureButton
var firework_template = preload("res://firework.tscn")
@export var heart_display: Node
@export var title: TextureButton
@export var game_over_display: TextureButton

var data : PackedStringArray
var attempt: Array[String]
var possibleLetters: Array[Control]
var letter_options: Array[String]
var score = 0
var current_word
var letters_chosen: Array[int]

var tutorial_mode = false
var was_correct: bool

var lives = 3


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("start")
	
	get_window().size_changed.connect(update_positions)

	var file = FileAccess.open("res://data.txt", FileAccess.READ)
	var totalData = file.get_as_text()
	data = totalData.split('\n')

	title_screen()

	pass # Replace with function body.
	
func title_screen():
	heart_display.hide()
	submit_button.hide()
	score_display.hide()
	title.show()
	title.disabled = false
	game_over_display.hide()
	game_over_display.disabled = true
	
func game_over_screen():
	game_over_display.show()
	game_over_display.disabled = false
	submit_button.hide()
	letters_chosen.clear()
	

func new_game():
	lives = 3
	score = 0
	score_display.set_score(score)
	heart_display.set_hearts(lives)
	title.hide()
	title.disabled = true
	tutorial()
	
func update_positions():
	var centre = DisplayServer.window_get_size().x / 2
	var letter_index = 0
	for possibleLetter in possibleLetters:
		possibleLetter.set_pos_glide(Vector2(centre + 120 * (float(letter_index - float(possibleLetters.size()) / 2)), 0))
		letter_index += 1
	
	update_chosen_positions()
	pass

func clear_word():
	for letter in possibleLetters:
		remove_child(letter)
	attempt.clear()
	possibleLetters.clear()
		
func tutorial():
	print("tutorial")
	title.hide()
	title.disabled = true
	heart_display.hide()
	letters_chosen.clear()
	possibleLetters.clear()
	tutorial_mode = true
	current_word = "stone"
	var i = 0
	for r in current_word:
		create_letter(r, i, current_word.length())
		i += 1
	submit_button.hide()
	force_select(0)
	
func force_select(index: int):
	var i = 0
	for letter in possibleLetters:
		if i == index:
			letter.enable()
		else:
			letter.disable()
		i += 1
				
func create_word():
	heart_display.show()
	letters_chosen.clear()
	possibleLetters.clear()
	score_display.show()
	tutorial_mode = false
	current_word = gen_random()
	while current_word.length() > 7 or current_word.length() < 3:
		current_word = gen_random()
	var i = 0
	for r in current_word:
		create_letter(r, i, current_word.length())
		i += 1
	for possibleLetter in possibleLetters:
		possibleLetter.set_tick_cross(was_correct)
	submit_button.hide()

func create_letter(value, index, total) -> void:
	var new_letter = letter.instantiate()
	new_letter.set_controller(self)
	new_letter.set_value(value, index)
	var centre = DisplayServer.window_get_size().x / 2
	new_letter.set_pos(Vector2(centre + (index - float(total) * 0.5) * 120, 0))
	add_child(new_letter)
	possibleLetters.push_back(new_letter)
	

func gen_random() -> String:
	var random = randi_range(0, data.size())
	return data[random]
	
func valid_word(test) -> bool:
	for word in data:
		if word == test:
			return true
			
	return false

func get_next_pos(index) -> Vector2:
	return Vector2(index * 120, 200)

func add_letter(letter: String, id: int) -> void:
	attempt.push_back(letter)
	submit_button.show()
	if tutorial_mode:
		submit_button.disable()
		if attempt.size() == 1:
			force_select(4)
			possibleLetters[0].reset_display()
		elif attempt.size() == 2:
			force_select(1)
			possibleLetters[0].reset_display()
			possibleLetters[4].reset_display()
		else:
			submit_button.enable()
	
	letters_chosen.append(id)
	
	update_chosen_positions()

	pass

func update_chosen_positions() -> void:
	var centre = DisplayServer.window_get_size().x / 2
	var letter_index = 0
	for letter_chosen in letters_chosen:
		possibleLetters[letter_chosen].set_pos_glide(Vector2(centre + 120 * (float(letter_index - float(letters_chosen.size()) / 2)), 200))
		letter_index += 1
		
	pass
	
func submit() -> void:
	var guess = ""
	for letter in attempt:
		guess += letter

	print(guess)
	if tutorial_mode:
		celebrate()
	else:
		was_correct = (valid_word(guess) and guess != current_word)
		if was_correct:
			score += guess.length()
			score_display.set_score(score)
			for i in range(guess.length()):
				celebrate()
		else:
			lives -= 1
			heart_display.lose_heart()

	clear_word()

	if lives == 0:
		game_over()
	else:
		create_word()
	
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func celebrate() -> void:
	var explosion = firework_template.instantiate()
	var screen_size = DisplayServer.window_get_size()
	explosion.position = Vector2(randf() * screen_size.x, randf() * screen_size.y * 0.8)
	add_child(explosion)


func _on_submit_pressed() -> void:
	print("click")
	submit()
	pass # Replace with function body.
	

func _on_title_pressed() -> void:
	new_game()
	pass # Replace with function body.
	
func game_over() -> void:
	game_over_screen()


func _on_gameover_pressed() -> void:
	title_screen()
	pass # Replace with function body.
