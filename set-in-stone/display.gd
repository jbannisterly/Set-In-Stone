extends TextureRect

var animation_index = 0
var animation_time = 0
var preloaded: Array[Resource]

const ANIMATION_TIME_NEEDED = 0.2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(8):
		preloaded.append(load("res://symbols/000" + str(i + 2) + ".png"))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	animation_time += delta
	if animation_time > ANIMATION_TIME_NEEDED:
		animation_index += 1
		if animation_index < preloaded.size():
			texture = preloaded[animation_index]
		animation_time = 0
	pass
