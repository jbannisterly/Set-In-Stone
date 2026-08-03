extends Control

var LIVE_TIME = 1.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	LIVE_TIME -= delta
	if LIVE_TIME < 0:
		queue_free()
	pass
