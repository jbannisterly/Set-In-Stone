extends TextureButton

var currentLetter = 0
var to_change: Array[int]
var elapsed_time = 0

const ANIMATION_RATE = 0.2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#texture_normal = preload("res://icon.svg")
	pass # Replace with function body.

func set_letter(letter: String) -> void:
	var letter_index = get_letter_index(letter)
	set_letter_index(letter_index)
	pass
	
func set_letter_index(letter_index: int) -> void:
	currentLetter = letter_index
	var address = get_address(currentLetter)
	texture_normal = load(address)

	pass
	
func animate_to_letter(letter: String) -> void:
	animate_to_letter_index(get_letter_index(letter))
	
func animate_to_letter_index(letter: int) -> void:
	elapsed_time = 0
	to_change = []
	
	if currentLetter != letter:
		if currentLetter != 73:
			if currentLetter % 2 == 1:
				to_change.push_back(currentLetter + 1)
			to_change.push_back(73)
		
		to_change.push_back(letter + 1)
		to_change.push_back(letter)
	
	
func get_address(index: int) -> String:
	if index < 10:
		return "res://alphabet/000" + str(index) + ".png"
	if index < 1 or index > 73:
		return "res://alphabet/0073.png"
	return "res://alphabet/00" + str(index) + ".png"

	
func get_letter_index(letter: String) -> int:
	var alphabet = "abcdefghijklmnopqrstuvwxyz1234567890"
	var count = 0
	for a in alphabet:
		count += 1
		if a == letter:
			if count < 10:
				return count
			return count
		count += 1 
	return 73

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if to_change.size() > 0:
		elapsed_time += delta
		if elapsed_time > ANIMATION_RATE:
			elapsed_time -= ANIMATION_RATE
			set_letter_index(to_change[0])
			to_change.pop_front()
		
	pass
