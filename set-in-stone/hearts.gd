extends Control

var base_heart = preload("res://heart.tscn")
var hearts: Array[Node]
var heart_count = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func lose_heart() -> void:
	heart_count -= 1
	hearts[heart_count].die()
	
func set_hearts(count) -> void:
	while hearts.size() < count:
		var new_heart = base_heart.instantiate()
		new_heart.position = Vector2(120 * hearts.size(), 0)
		hearts.append(new_heart)
		add_child(new_heart)
	heart_count = count
	for heart in hearts:
		heart.live()
	
	for heart in hearts:
		heart.show()
