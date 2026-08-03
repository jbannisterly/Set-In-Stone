extends Control


@export var text: TextureButton

var controller: Control
var my_value: String
var target_position: Vector2
var id: int

const SPEED = 10

func set_controller(inController) -> void:
	controller = inController

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func set_value(value, inId) -> void:
	my_value = value
	id = inId
	print("my id is " + str(id))
	text.animate_to_letter(value)

func set_tick_cross(correct) -> void:
	if correct:
		text.set_tick()
	else:
		text.set_cross()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += (target_position - position) * SPEED * delta
	
	if (target_position - position).length_squared() < 0.1:
		position = target_position
	pass

func disable() -> void:
	text.disable()
	
func enable() -> void:
	text.enable()
	
func reset_display() -> void:
	text.enable()
	text.disabled = true

func set_pos(inPosition) -> void:
	position = inPosition
	target_position = inPosition
	
func set_pos_glide(inPosition) -> void:
	target_position = inPosition

func _on_button_pressed() -> void:
	controller.add_letter(my_value, id)
	#set_pos_glide(new_position)
	text.disabled = true
	pass # Replace with function body.
