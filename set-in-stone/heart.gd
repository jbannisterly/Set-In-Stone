extends TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	live()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func die() -> void:
	texture = load("res://symbols_2/0002.png")
	
func live() -> void:
	print("i exist")
	print(global_position)
	texture = load("res://symbols_2/0001.png")
