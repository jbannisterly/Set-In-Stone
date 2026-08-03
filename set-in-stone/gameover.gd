extends TextureButton

const ANIMATION_CONST = 0.6
var total_time = 0
var titles: Array[Resource]
var index = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	titles.append(preload("res://gameover/0001.png"))
	titles.append(preload("res://gameover/0002.png"))
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	total_time += delta
	if total_time > ANIMATION_CONST:
		texture_normal = titles[index]
		total_time = 0
		index = 1 - index
	pass
